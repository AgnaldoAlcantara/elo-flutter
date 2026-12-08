import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';

import 'api_config.dart';
import 'auth_service.dart';
import 'local_database.dart';
import 'network_status_service.dart';

class SyncSnapshot {
  const SyncSnapshot({
    this.pending = 0,
    this.rejected = 0,
    this.syncing = false,
  });
  final int pending;
  final int rejected;
  final bool syncing;

  SyncSnapshot copyWith({int? pending, int? rejected, bool? syncing}) =>
      SyncSnapshot(
        pending: pending ?? this.pending,
        rejected: rejected ?? this.rejected,
        syncing: syncing ?? this.syncing,
      );
}

class SyncService {
  SyncService._();
  static final instance = SyncService._();

  final state = ValueNotifier<SyncSnapshot>(const SyncSnapshot());
  final _db = LocalDatabase.instance;
  StreamSubscription<bool>? _netSub;
  Timer? _timer;
  bool _running = false;
  bool _again = false;

  void start() {
    if (_netSub != null) return;
    _netSub = NetworkStatusService.instance.changes.listen((online) {
      if (online) unawaited(syncNow());
    });
    _timer = Timer.periodic(const Duration(minutes: 2), (_) => syncNow());
    unawaited(syncNow());
  }

  void onLocalChange() {
    unawaited(refreshCounts());
    unawaited(syncNow());
  }

  Future<void> refreshCounts() async {
    state.value = state.value.copyWith(
      pending: await _db.countPending(),
      rejected: await _db.countRejected(),
    );
  }

  Future<void> syncNow() async {
    if (!await AuthService.instance.hasSession) {
      await refreshCounts();
      return;
    }
    if (_running) {
      _again = true; 
      return;
    }
    _running = true;
    state.value = state.value.copyWith(syncing: true);
    try {
      do {
        _again = false;
        await _sendProperties();
        await _sendVisits();
      } while (_again);
    } on _Offline {} catch (e) {
      debugPrint('[sync] falha: $e');
    } finally {
      _running = false;
      state.value = state.value.copyWith(syncing: false);
      await refreshCounts();
    }
  }

  Future<void> _sendProperties() async {
    for (final p in await _db.getPendingProperties()) {
      // Registros antigos não possuem a chave do catálogo nem coordenadas.
      // Não associamos uma rua apenas pelo nome, pois isso pode apontar para
      // outra rua homônima ou outro bairro.
      if (p.streetId.isEmpty || p.latitude == null || p.longitude == null) {
        debugPrint('[sync] imóvel local ${p.id} aguardando rua do catálogo/GPS');
        continue;
      }
      final complemento = [p.unit, p.complement]
          .where((value) => value?.trim().isNotEmpty == true)
          .map((value) => value!.trim())
          .join(' • ');
      final res = await _post('/imoveis/enviar', {
        'ruaId': p.streetId,
        'numero': p.number,
        'complemento': complemento.isEmpty ? null : complemento,
        'tipoImovel': _apiPropertyType(p.type),
        'latitude': p.latitude,
        'longitude': p.longitude,
      });
      if (res.ok) {
        await _db.markPropertySynced(
          p.id!,
          '${res.body['id']}',
          latitude: (res.body['latitude'] as num?)?.toDouble(),
          longitude: (res.body['longitude'] as num?)?.toDouble(),
        );
      } else if (res.rejected) {
        await _db.markPropertyRejected(p.id!);
      } else {
        throw const _Offline();
      }
    }
  }

  String _apiPropertyType(String type) {
    switch (type.trim().toLowerCase()) {
      case 'casa':
        return 'CASA';
      case 'apartamento':
        return 'APARTAMENTO';
      case 'comércio':
      case 'comercio':
        return 'COMERCIO';
      case 'terreno':
      case 'terreno baldio':
        return 'TERRENO_BALDIO';
      case 'escola':
        return 'ESCOLA';
      case 'unidade de saúde':
      case 'unidade saude':
        return 'UNIDADE_SAUDE';
      default:
        return 'OUTRO';
    }
  }

  Future<void> _sendVisits() async {
    for (final v in await _db.getPendingVisits()) {
      final id = v['id'] as int;
      final propStatus = v['property_sync_status'] as String?;
      if (propStatus == 'rejected') {
        await _db.markVisitRejected(id);
        continue;
      }
      final propServerId = v['property_server_id'] as String?;
      if (propServerId == null) continue;
      final focus = v['had_focus'];
      final res = await _post('/visits', {
        'local_id': id,
        'property_server_id': propServerId,
        'visit_type': v['visit_type'],
        'result': v['result'],
        'had_focus': focus == null ? null : focus == 1,
        'action_taken': v['action_taken'],
        'visited_at': v['visited_at'],
        'observations': v['observations'],
      });
      if (res.ok) {
        await _db.markVisitSynced(id, '${res.body['id']}');
      } else if (res.rejected) {
        await _db.markVisitRejected(id);
      } else {
        throw const _Offline();
      }
    }
  }

  Future<_Result> _post(String path, Map<String, Object?> body) async {
    final client = HttpClient()
      ..connectionTimeout = const Duration(seconds: 10);
    try {
      final req = await client.postUrl(Uri.parse('${ApiConfig.baseUrl}$path'));
      req.headers.contentType = ContentType.json;
      final token = await AuthService.instance.accessToken;
      if (token != null && token.isNotEmpty) {
        req.headers.set(HttpHeaders.authorizationHeader, 'Bearer $token');
      }
      req.add(utf8.encode(jsonEncode(body)));
      final res = await req.close().timeout(const Duration(seconds: 20));
      final text = await res.transform(utf8.decoder).join();
      Map<String, dynamic> json = {};
      try {
        final d = jsonDecode(text);
        if (d is Map<String, dynamic>) json = d;
      } catch (_) {}
      return _Result(res.statusCode, json);
    } on SocketException {
      throw const _Offline();
    } on HttpException {
      throw const _Offline();
    } on TimeoutException {
      throw const _Offline();
    } finally {
      client.close(force: true);
    }
  }

  Future<void> stop() async {
    _timer?.cancel();
    _timer = null;
    await _netSub?.cancel();
    _netSub = null;
  }
}

class _Result {
  _Result(this.status, this.body);
  final int status;
  final Map<String, dynamic> body;
  bool get ok => status >= 200 && status < 300;

  bool get rejected =>
      status >= 400 && status < 500 && status != 408 && status != 429;
}

class _Offline implements Exception {
  const _Offline();
}
