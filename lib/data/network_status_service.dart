import 'dart:async';
import 'dart:io';

import 'api_config.dart';

class NetworkStatusService {
  NetworkStatusService._();
  static final instance = NetworkStatusService._();

  final StreamController<bool> _controller = StreamController<bool>.broadcast();
  Timer? _timer;
  bool? _current;
  Future<void>? _checking;

  static const checkInterval = Duration(seconds: 5);
  static const checkTimeout = Duration(seconds: 2);

  bool? get current => _current;

  Stream<bool> get changes {
    _startPolling();
    return _controller.stream;
  }

  void checkNow() {
    _startPolling();
    unawaited(_checkAndPublish());
  }

  void _startPolling() {
    if (_timer != null) return;
    unawaited(_checkAndPublish());
    _timer = Timer.periodic(checkInterval, (_) {
      unawaited(_checkAndPublish());
    });
  }

  Future<void> _checkAndPublish() {
    final active = _checking;
    if (active != null) return active;
    final task = _performCheck();
    _checking = task;
    return task.whenComplete(() {
      if (identical(_checking, task)) _checking = null;
    });
  }

  Future<void> _performCheck() async {
    var online = false;
    try {
      final uri = Uri.tryParse(ApiConfig.baseUrl);
      if (uri != null && uri.host.isNotEmpty) {
        final port = uri.hasPort ? uri.port : (uri.scheme == 'https' ? 443 : 80);
        final socket = await Socket.connect(uri.host, port, timeout: checkTimeout);
        socket.destroy();
        online = true;
      } else {
        final addresses = await InternetAddress.lookup('example.com')
            .timeout(checkTimeout);
        online = addresses.isNotEmpty;
      }
    } on SocketException {
      online = false;
    } on TimeoutException {
      online = false;
    } catch (_) {
      online = false;
    }
    if (_current == online || _controller.isClosed) return;
    _current = online;
    _controller.add(online);
  }

  Future<void> dispose() async {
    _timer?.cancel();
    _timer = null;
    await _controller.close();
  }
}
