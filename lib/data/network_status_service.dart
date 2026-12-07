import 'dart:async';
import 'dart:io';

class NetworkStatusService {
  NetworkStatusService._();
  static final instance = NetworkStatusService._();
  final StreamController<bool> _controller = StreamController<bool>.broadcast();
  Timer? _timer;
  bool? _current;

  bool? get current => _current;
  Stream<bool> get changes {
    _startPolling();
    return _controller.stream;
  }

  void _startPolling() {
    if (_timer != null) return;
    unawaited(_checkAndPublish());
    _timer = Timer.periodic(const Duration(seconds: 15), (_) {
      unawaited(_checkAndPublish());
    });
  }

  Future<void> _checkAndPublish() async {
    var online = false;
    try {
      final addresses = await InternetAddress.lookup('example.com')
          .timeout(const Duration(seconds: 3));
      online = addresses.isNotEmpty && addresses.first.rawAddress.isNotEmpty;
    } on SocketException {
      online = false;
    } on TimeoutException {
      online = false;
    }
    if (_current == online || _controller.isClosed) return;
    _current = online;
    _controller.add(online);
  }
}
