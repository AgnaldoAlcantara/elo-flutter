import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';

import '../models/catalog_street.dart';
import 'local_database.dart';
import 'auth_service.dart';
import 'network_status_service.dart';
import 'api_config.dart';

enum CatalogSyncStatus { idle, syncing, upToDate, updated, failed }

class CatalogSyncService {
  CatalogSyncService._();
  static final instance = CatalogSyncService._();

  static String get baseUrl => ApiConfig.baseUrl;

  static const minInterval = Duration(minutes: 10);

  final state = ValueNotifier<CatalogSyncStatus>(CatalogSyncStatus.idle);
  final _db = LocalDatabase.instance;
  StreamSubscription<bool>? _netSub;
  bool _running = false;
  DateTime? _lastTry;

  void start() {
    if (_netSub != null) return;
    _netSub = NetworkStatusService.instance.changes.listen((online) {
      if (online) unawaited(sync());
    });
    unawaited(sync());
  }

  Future<CatalogInfo> info() => _db.catalogInfo();

  Future<bool> sync({bool force = false}) async {
    if (!await AuthService.instance.hasSession) return false;
    if (_running) return false;
    final last = _lastTry;
    if (!force &&
        last != null &&
        DateTime.now().difference(last) < minInterval) {
      return false;
    }
    _running = true;
    _lastTry = DateTime.now();
    state.value = CatalogSyncStatus.syncing;
    try {
      final local = await _db.catalogInfo();
      if (baseUrl.trim().isEmpty) {
        throw StateError('Defina ELODENGUE_API_URL para acessar o backend.');
      }
      final remote =
          await _getJson('/api/v1/catalogo/versao') as Map<String, dynamic>;
      final versao = remote['versao']?.toString() ?? '';
      if (versao.isEmpty) {
        throw const FormatException('A API não retornou a versão do catálogo.');
      }
      if (!local.isEmpty && local.versao == versao) {
        await _db.touchCatalogChecked();
        state.value = CatalogSyncStatus.upToDate;
        return true;
      }
      await _download();
      state.value = CatalogSyncStatus.updated;
      return true;
    } catch (e) {
      debugPrint('[catálogo] falha na sincronização: $e');
      _lastTry = null;
      state.value = CatalogSyncStatus.failed;
      return false;
    } finally {
      _running = false;
    }
  }

  Future<void> _download() async {
    final pacote =
        await _getJson('/api/v1/catalogo/completo') as Map<String, dynamic>;

    final versao = pacote['versao']?.toString();
    if (versao == null || versao.isEmpty) {
      throw const FormatException('A resposta do catálogo não contém versão.');
    }

    final ruasRaw = pacote['ruas'];
    final bairrosRaw = pacote['bairros'];
    if (ruasRaw is! List || bairrosRaw is! List) {
      throw const FormatException(
        'A resposta do catálogo precisa conter as listas ruas e bairros.',
      );
    }

    final geometriasBairros =
        pacote['geometrias_bairros'] ?? pacote['geometriasBairros'];
    if (geometriasBairros is! Map && geometriasBairros is! List) {
      throw const FormatException(
        'A resposta do catálogo não contém geometrias_bairros.',
      );
    }

    await _db.replaceCatalog(
      versao: versao,
      ruas: ruasRaw.cast<Map<String, dynamic>>(),
      bairros: bairrosRaw.cast<Map<String, dynamic>>(),
      geometriasBairros: geometriasBairros,
    );
  }

  Future<void> stop() async {
    await _netSub?.cancel();
    _netSub = null;
  }

  Future<Object?> _getJson(String path) async {
    final client = HttpClient()
      ..connectionTimeout = const Duration(seconds: 10);
    try {
      final req = await client.getUrl(Uri.parse('$baseUrl$path'));
      req.headers.set(HttpHeaders.acceptHeader, 'application/json');
      final token = await AuthService.instance.accessToken;
      if (token != null && token.isNotEmpty) {
        req.headers.set(HttpHeaders.authorizationHeader, 'Bearer $token');
      }
      final res = await req.close().timeout(const Duration(seconds: 45));
      if (res.statusCode != 200) {
        throw HttpException('HTTP ${res.statusCode} em $path');
      }
      final body = await res
          .transform(utf8.decoder)
          .join()
          .timeout(const Duration(seconds: 45));
      return jsonDecode(body);
    } finally {
      client.close(force: true);
    }
  }
}
