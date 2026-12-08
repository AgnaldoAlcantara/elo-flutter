import 'dart:async';

import 'package:flutter/foundation.dart';

import 'api_client.dart';
import 'auth_service.dart';
import 'local_database.dart';
import 'network_status_service.dart';
import '../models/property.dart';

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
  static const _parallelSends = 3;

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
    } on _Offline {
      debugPrint('[sync] aguardando conectividade ou resposta válida do servidor');
    } catch (e) {
      debugPrint('[sync] falha: $e');
    } finally {
      _running = false;
      state.value = state.value.copyWith(syncing: false);
      await refreshCounts();
    }
  }

  Future<void> _sendProperties() async {
    final pending = await _db.getPendingProperties();
    for (var i = 0; i < pending.length; i += _parallelSends) {
      final batch = pending.skip(i).take(_parallelSends);
      await Future.wait(batch.map(_sendProperty));
    }
  }

  Future<void> _sendProperty(Property p) async {
    if (p.streetId.isEmpty || p.latitude == null || p.longitude == null) {
      debugPrint('[sync] imóvel local ${p.id} aguardando rua do catálogo/GPS');
      return;
    }
    final complemento = [p.unit, p.complement]
        .where((value) => value?.trim().isNotEmpty == true)
        .map((value) => value!.trim())
        .join(' • ');
    final res = await ApiClient.instance.post('/imoveis/enviar', {
      'ruaId': p.streetId,
      'numero': p.number,
      'complemento': complemento.isEmpty ? null : complemento,
      'tipoImovel': _apiPropertyType(p.type),
      'latitude': p.latitude,
      'longitude': p.longitude,
    }, idempotencyKey: 'imovel-${p.id}');
    if (res.isSuccess) {
      final serverId = res.body['id'];
      if (serverId == null) throw const _Offline();
      await _db.markPropertySynced(
        p.id!,
        '$serverId',
        latitude: (res.body['latitude'] as num?)?.toDouble(),
        longitude: (res.body['longitude'] as num?)?.toDouble(),
      );
    } else if (res.isRejected) {
      await _db.markPropertyRejected(p.id!);
    } else {
      throw const _Offline();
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
    final pending = await _db.getPendingVisits();
    for (var i = 0; i < pending.length; i += _parallelSends) {
      final batch = pending.skip(i).take(_parallelSends);
      await Future.wait(batch.map(_sendVisit));
    }
  }

  Future<void> _sendVisit(Map<String, Object?> v) async {
    final id = v['id'] as int;
    final propStatus = v['property_sync_status'] as String?;
    if (propStatus == 'rejected') {
      await _db.markVisitRejected(id);
      return;
    }
    final propServerId = v['property_server_id'] as String?;
    if (propServerId == null) return;
    final focus = v['had_focus'];
    final res = await ApiClient.instance.post('/visits', {
      'local_id': id,
      'property_server_id': propServerId,
      'visit_type': v['visit_type'],
      'result': v['result'],
      'had_focus': focus == null ? null : focus == 1,
      'action_taken': v['action_taken'],
      'visited_at': v['visited_at'],
      'observations': v['observations'],
    }, idempotencyKey: 'visita-$id');
    if (res.isSuccess) {
      final serverId = res.body['id'];
      if (serverId == null) throw const _Offline();
      await _db.markVisitSynced(id, '$serverId');
    } else if (res.isRejected) {
      await _db.markVisitRejected(id);
    } else {
      throw const _Offline();
    }
  }

  Future<void> stop() async {
    _timer?.cancel();
    _timer = null;
    await _netSub?.cancel();
    _netSub = null;
  }
}

class _Offline implements Exception {
  const _Offline();
}
