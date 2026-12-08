import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import 'api_config.dart';

class AuthService {
  AuthService._();
  static final instance = AuthService._();

  static const _storage = FlutterSecureStorage();
  static const _accessKey = 'elodengue_access_token';
  static const _refreshKey = 'elodengue_refresh_token';
  static const _userKey = 'elodengue_user';

  static Future<String?>? _refreshInFlight;
  static const _refreshBeforeExpiry = Duration(seconds: 60);

  Future<String?> get accessToken async {
    final token = await _storage.read(key: _accessKey);
    if (token == null || token.trim().isEmpty) return token;

    final expiresAt = _jwtExpiration(token);
    if (expiresAt == null ||
        expiresAt.isAfter(DateTime.now().add(_refreshBeforeExpiry))) {
      return token;
    }

    final pending = _refreshInFlight;
    if (pending != null) return pending;

    final renewal = _refreshAccessToken();
    _refreshInFlight = renewal;
    try {
      return await renewal;
    } finally {
      if (identical(_refreshInFlight, renewal)) {
        _refreshInFlight = null;
      }
    }
  }

  Future<String?> refreshSession() async {
    final pending = _refreshInFlight;
    if (pending != null) return pending;
    final renewal = _refreshAccessToken();
    _refreshInFlight = renewal;
    try {
      return await renewal;
    } finally {
      if (identical(_refreshInFlight, renewal)) {
        _refreshInFlight = null;
      }
    }
  }

  Future<String?> get refreshToken => _storage.read(key: _refreshKey);
  Future<String?> get savedUser => _storage.read(key: _userKey);

  Future<Map<String, dynamic>?> get user async {
    final raw = await savedUser;
    if (raw == null || raw.isEmpty) return null;
    try {
      final decoded = jsonDecode(raw);
      if (decoded is Map<String, dynamic>) return decoded;
    } catch (_) {}
    return null;
  }

  Future<bool> get hasSession async {
    final access = (await _storage.read(key: _accessKey))?.trim();
    final refresh = (await _storage.read(key: _refreshKey))?.trim();
    return (access?.isNotEmpty == true) || (refresh?.isNotEmpty == true);
  }

  DateTime? _jwtExpiration(String token) {
    try {
      final parts = token.split('.');
      if (parts.length != 3) return null;
      final normalized = base64Url.normalize(parts[1]);
      final payload = jsonDecode(utf8.decode(base64Url.decode(normalized)));
      if (payload is! Map<String, dynamic>) return null;
      final exp = payload['exp'];
      if (exp is int) {
        return DateTime.fromMillisecondsSinceEpoch(
          exp * 1000,
          isUtc: true,
        ).toLocal();
      }
      if (exp is num) {
        return DateTime.fromMillisecondsSinceEpoch(
          exp.toInt() * 1000,
          isUtc: true,
        ).toLocal();
      }
    } catch (_) {
    }
    return null;
  }

  Future<String?> _refreshAccessToken() async {
    final oldAccess = (await _storage.read(key: _accessKey))?.trim();
    final refresh = (await _storage.read(key: _refreshKey))?.trim();
    if (refresh == null || refresh.isEmpty) {
      await _storage.delete(key: _accessKey);
      return null;
    }
    if (ApiConfig.baseUrl.trim().isEmpty) return oldAccess;

    final client = HttpClient()
      ..connectionTimeout = const Duration(seconds: 10);
    try {
      final request = await client.postUrl(
        Uri.parse('${ApiConfig.baseUrl}/auth/refresh'),
      );
      request.headers.contentType = ContentType.json;
      request.headers.set(HttpHeaders.acceptHeader, 'application/json');
      request.add(utf8.encode(jsonEncode({'refreshToken': refresh})));
      final response = await request.close().timeout(
        const Duration(seconds: 20),
      );
      final bodyText = await response.transform(utf8.decoder).join();
      if (response.statusCode == 401 || response.statusCode == 403) {
        await _storage.delete(key: _accessKey);
        await _storage.delete(key: _refreshKey);
        return null;
      }
      if (response.statusCode < 200 || response.statusCode >= 300) {
        return oldAccess;
      }

      Map<String, dynamic> body = {};
      try {
        final decoded = jsonDecode(bodyText);
        if (decoded is Map<String, dynamic>) body = decoded;
      } catch (_) {}

      final newAccess = _findToken(body, const [
        'accessToken',
        'access_token',
        'token',
        'jwt',
      ]);
      final newRefresh = _findToken(body, const [
        'refreshToken',
        'refresh_token',
      ]);
      if (newAccess == null || newRefresh == null) return oldAccess;

      await _storage.write(key: _accessKey, value: newAccess);
      await _storage.write(key: _refreshKey, value: newRefresh);
      return newAccess;
    } catch (_) {
      return oldAccess;
    } finally {
      client.close(force: true);
    }
  }

  Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  }) =>
      _authenticate('/auth/login', {'email': email.trim(), 'senha': password});

  Future<void> startRegistration({
    required String name,
    required String email,
    required String password,
    String? phone,
  }) => _postPublic('/auth/register/start', {
    'nome': name.trim(),
    'email': email.trim().toLowerCase(),
    'senha': password,
    'telefone': (phone == null || phone.trim().isEmpty) ? null : phone.trim(),
  });

  Future<void> verifyRegistration({
    required String email,
    required String code,
  }) => _postPublic('/auth/register/verify', {
    'email': email.trim().toLowerCase(),
    'codigo': code.trim(),
  });

  Future<void> _postPublic(String path, Map<String, Object?> payload) async {
    if (ApiConfig.baseUrl.trim().isEmpty) {
      throw const AuthException(
        'Endereço da API não configurado. Defina ELODENGUE_API_URL.',
      );
    }
    final client = HttpClient()
      ..connectionTimeout = const Duration(seconds: 10);
    try {
      final request = await client.postUrl(
        Uri.parse('${ApiConfig.baseUrl}$path'),
      );
      request.headers.contentType = ContentType.json;
      request.headers.set(HttpHeaders.acceptHeader, 'application/json');
      request.add(utf8.encode(jsonEncode(payload)));
      final response = await request.close().timeout(
        const Duration(seconds: 20),
      );
      final bodyText = await response.transform(utf8.decoder).join();
      if (response.statusCode < 200 || response.statusCode >= 300) {
        Map<String, dynamic> body = {};
        try {
          final decoded = jsonDecode(bodyText);
          if (decoded is Map<String, dynamic>) body = decoded;
        } catch (_) {}
        throw AuthException(
          _errorMessage(
            body,
            response.statusCode,
            'Não foi possível concluir o cadastro',
          ),
        );
      }
    } on SocketException {
      throw const AuthException('Sem conexão com o servidor.');
    } on TimeoutException {
      throw const AuthException(
        'O servidor demorou a responder. Tente novamente.',
      );
    } on HttpException catch (e) {
      throw AuthException(e.message);
    } catch (e) {
      if (e is AuthException) rethrow;
      throw AuthException('Falha no cadastro: $e');
    } finally {
      client.close(force: true);
    }
  }

  String _errorMessage(Map<String, dynamic> body, int status, String fallback) {
    final errors = body['errors'];
    if (errors is List) {
      final messages = errors
          .whereType<Map>()
          .map((e) => e['message']?.toString().trim() ?? '')
          .where((m) => m.isNotEmpty)
          .toList();
      if (messages.isNotEmpty) return messages.join('\n');
    }
    final raw =
        body['message'] ?? body['mensagem'] ?? body['title'] ?? body['error'];
    final text = raw?.toString().trim();
    if (text != null && text.isNotEmpty) return text;
    return '$fallback (HTTP $status).';
  }

  Future<Map<String, dynamic>> _authenticate(
    String path,
    Map<String, Object?> payload,
  ) async {
    if (ApiConfig.baseUrl.trim().isEmpty) {
      throw const AuthException(
        'Endereço da API não configurado. Defina ELODENGUE_API_URL.',
      );
    }

    final client = HttpClient()
      ..connectionTimeout = const Duration(seconds: 10);
    try {
      final request = await client.postUrl(
        Uri.parse('${ApiConfig.baseUrl}$path'),
      );
      request.headers.contentType = ContentType.json;
      request.headers.set(HttpHeaders.acceptHeader, 'application/json');
      request.add(utf8.encode(jsonEncode(payload)));
      final response = await request.close().timeout(
        const Duration(seconds: 20),
      );
      final bodyText = await response.transform(utf8.decoder).join();
      Map<String, dynamic> body = {};
      try {
        final decoded = jsonDecode(bodyText);
        if (decoded is Map<String, dynamic>) body = decoded;
      } catch (_) {}

      if (response.statusCode < 200 || response.statusCode >= 300) {
        throw AuthException(
          _errorMessage(body, response.statusCode, 'Não foi possível entrar'),
        );
      }

      final access = _findToken(body, const [
        'accessToken',
        'access_token',
        'token',
        'jwt',
      ]);
      if (access == null || access.isEmpty) {
        throw const AuthException(
          'A API respondeu, mas não retornou o token de acesso esperado.',
        );
      }
      final refresh = _findToken(body, const ['refreshToken', 'refresh_token']);
      await _storage.write(key: _accessKey, value: access);
      await _storage.delete(key: _userKey);
      if (refresh != null && refresh.isNotEmpty) {
        await _storage.write(key: _refreshKey, value: refresh);
      } else {
        await _storage.delete(key: _refreshKey);
      }
      try {
        await fetchCurrentUser();
      } catch (_) {
      }
      return body;
    } on SocketException {
      throw const AuthException('Sem conexão com o servidor.');
    } on HttpException catch (e) {
      throw AuthException(e.message);
    } on FormatException {
      throw const AuthException('Resposta inválida do servidor.');
    } catch (e) {
      if (e is AuthException) rethrow;
      throw AuthException('Falha ao autenticar: $e');
    } finally {
      client.close(force: true);
    }
  }

  Future<Map<String, dynamic>> fetchCurrentUser() async {
    final token = await accessToken;
    if (token == null || token.trim().isEmpty) {
      throw const AuthException('Sessão não encontrada. Faça login novamente.');
    }
    if (ApiConfig.baseUrl.trim().isEmpty) {
      throw const AuthException('Endereço da API não configurado.');
    }

    final client = HttpClient()
      ..connectionTimeout = const Duration(seconds: 10);
    try {
      final request = await client.getUrl(
        Uri.parse('${ApiConfig.baseUrl}/usuarios/me'),
      );
      request.headers.set(HttpHeaders.acceptHeader, 'application/json');
      request.headers.set(
        HttpHeaders.authorizationHeader,
        'Bearer ${token.trim()}',
      );
      final response = await request.close().timeout(
        const Duration(seconds: 20),
      );
      final bodyText = await response.transform(utf8.decoder).join();
      if (response.statusCode < 200 || response.statusCode >= 300) {
        throw AuthException(
          'Não foi possível carregar o usuário (HTTP ${response.statusCode}).',
        );
      }
      final decoded = jsonDecode(bodyText);
      if (decoded is! Map<String, dynamic>) {
        throw const AuthException('Resposta inválida ao consultar o usuário.');
      }
      final candidate =
          decoded['usuario'] ??
          decoded['user'] ??
          decoded['dados'] ??
          decoded['data'] ??
          decoded;
      if (candidate is! Map<String, dynamic>) {
        throw const AuthException('A API não retornou os dados do usuário.');
      }
      await _storage.write(key: _userKey, value: jsonEncode(candidate));
      return candidate;
    } on SocketException {
      throw const AuthException('Sem conexão ao carregar os dados do usuário.');
    } on HttpException catch (e) {
      throw AuthException(e.message);
    } on FormatException {
      throw const AuthException(
        'Resposta inválida do servidor ao carregar o usuário.',
      );
    } finally {
      client.close(force: true);
    }
  }

  String? _findToken(Map<String, dynamic> source, List<String> keys) {
    for (final key in keys) {
      final value = source[key];
      if (value is String && value.trim().isNotEmpty) return value.trim();
    }
    for (final nestedKey in const ['tokens', 'data', 'dados']) {
      final nested = source[nestedKey];
      if (nested is Map<String, dynamic>) {
        final found = _findToken(nested, keys);
        if (found != null) return found;
      }
    }
    return null;
  }

  Future<void> logout() async {
    try {
      await _remoteLogout();
    } catch (_) {
    }
    await _storage.delete(key: _accessKey);
    await _storage.delete(key: _refreshKey);
    await _storage.delete(key: _userKey);
  }
}

extension _RemoteLogout on AuthService {
  Future<void> _remoteLogout() async {
    final access = (await accessToken)?.trim();
    if (access == null || access.isEmpty) return;
    if (ApiConfig.baseUrl.trim().isEmpty) return;
    final refresh = (await refreshToken)?.trim();

    final client = HttpClient()..connectionTimeout = const Duration(seconds: 5);
    try {
      final request = await client.postUrl(
        Uri.parse('${ApiConfig.baseUrl}/auth/logout'),
      );
      request.headers.contentType = ContentType.json;
      request.headers.set(HttpHeaders.acceptHeader, 'application/json');
      request.headers.set(HttpHeaders.authorizationHeader, 'Bearer $access');
      request.add(
        utf8.encode(
          jsonEncode({
            if (refresh != null && refresh.isNotEmpty) 'refreshToken': refresh,
          }),
        ),
      );
      final response = await request.close().timeout(
        const Duration(seconds: 8),
      );
      await response.drain<void>();
    } finally {
      client.close(force: true);
    }
  }
}

class AuthException implements Exception {
  const AuthException(this.message);
  final String message;
  @override
  String toString() => message;
}
