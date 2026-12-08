import 'dart:convert';
import 'dart:io';

import 'auth_service.dart';
import 'api_config.dart';

class ApiResponse {
  const ApiResponse(this.statusCode, this.body);
  final int statusCode;
  final Map<String, dynamic> body;
  bool get isSuccess => statusCode >= 200 && statusCode < 300;
  bool get isRejected =>
      statusCode >= 400 && statusCode < 500 &&
      statusCode != 401 && statusCode != 408 && statusCode != 429;
}

class ApiClient {
  ApiClient._();
  static final instance = ApiClient._();

  final HttpClient _client = HttpClient()
    ..connectionTimeout = const Duration(seconds: 8)
    ..idleTimeout = const Duration(seconds: 30)
    ..maxConnectionsPerHost = 8;

  Future<ApiResponse> get(String path, {bool authenticated = true}) =>
      _send('GET', path, authenticated: authenticated);

  Future<ApiResponse> post(
    String path,
    Map<String, Object?> body, {
    String? idempotencyKey,
  }) => _send(
    'POST',
    path,
    body: body,
    idempotencyKey: idempotencyKey,
  );

  Future<ApiResponse> _send(
    String method,
    String path, {
    Map<String, Object?>? body,
    bool authenticated = true,
    String? idempotencyKey,
  }) async {
    final uri = Uri.parse('${ApiConfig.baseUrl}$path');
    Future<ApiResponse> execute(String? token) async {
      final request = await _client.openUrl(method, uri).timeout(
        const Duration(seconds: 12),
      );
      request.headers.set(HttpHeaders.acceptHeader, 'application/json');
      if (body != null) request.headers.contentType = ContentType.json;
      if (token != null && token.isNotEmpty) {
        request.headers.set(HttpHeaders.authorizationHeader, 'Bearer $token');
      }
      if (idempotencyKey != null) {
        request.headers.set('Idempotency-Key', idempotencyKey);
      }
      if (body != null) request.add(utf8.encode(jsonEncode(body)));
      final response = await request.close().timeout(
        const Duration(seconds: 30),
      );
      final text = await response.transform(utf8.decoder).join().timeout(
        const Duration(seconds: 30),
      );
      Map<String, dynamic> decoded = {};
      try {
        final value = jsonDecode(text);
        if (value is Map<String, dynamic>) decoded = value;
      } catch (_) {}
      return ApiResponse(response.statusCode, decoded);
    }

    final token = authenticated ? await AuthService.instance.accessToken : null;
    var result = await execute(token);
    if (authenticated && result.statusCode == 401) {
      final renewed = await AuthService.instance.refreshSession();
      if (renewed != null && renewed.isNotEmpty && renewed != token) {
        result = await execute(renewed);
      }
    }
    return result;
  }
}
