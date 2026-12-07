import 'dart:async';

import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';

import '../app.dart';
import '../services/location_service.dart';

class LocationGate extends StatefulWidget {
  const LocationGate({super.key, required this.child});
  final Widget child;

  @override
  State<LocationGate> createState() => _LocationGateState();
}

class _LocationGateState extends State<LocationGate>
    with WidgetsBindingObserver {
  LocationStatus _status = LocationStatus.checking;
  StreamSubscription<ServiceStatus>? _serviceSub;
  bool _askedOnce = false;
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _serviceSub = LocationService.serviceStatusStream.listen((_) => _refresh());
    _firstCheck();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _serviceSub?.cancel();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) _refresh();
  }

  Future<void> _firstCheck() async {
    var s = await LocationService.check();
    if (s == LocationStatus.denied && !_askedOnce) {
      _askedOnce = true;
      s = await LocationService.requestPermission();
    }
    _set(s);
  }

  Future<void> _refresh() async {
    if (_busy) return;
    _set(await LocationService.check());
  }

  void _set(LocationStatus s) {
    if (mounted && s != _status) setState(() => _status = s);
  }

  Future<void> _onAction() async {
    if (_busy) return;
    _busy = true;
    try {
      switch (_status) {
        case LocationStatus.serviceDisabled:
          await LocationService.openLocationSettings();
          break;
        case LocationStatus.denied:
          _set(await LocationService.requestPermission());
          break;
        case LocationStatus.deniedForever:
          await LocationService.openAppSettings();
          break;
        case LocationStatus.checking:
        case LocationStatus.granted:
          break;
      }
    } finally {
      _busy = false;
    }
    await _refresh();
  }

  @override
  Widget build(BuildContext context) {
    switch (_status) {
      case LocationStatus.granted:
        return widget.child;
      case LocationStatus.checking:
        return const Scaffold(body: Center(child: CircularProgressIndicator()));
      case LocationStatus.serviceDisabled:
        return _Blocked(
          icon: Icons.location_off_outlined,
          title: 'Ative a localização',
          message:
              'O GPS do aparelho está desligado. Ative-o para o app sugerir a '
              'rua onde você está.',
          button: 'Ativar localização',
          onPressed: _onAction,
        );
      case LocationStatus.denied:
        return _Blocked(
          icon: Icons.location_searching,
          title: 'Permita o acesso à localização',
          message:
              'Precisamos da sua localização para encontrar a rua e os '
              'cruzamentos próximos. Sem ela não é possível continuar.',
          button: 'Permitir localização',
          onPressed: _onAction,
        );
      case LocationStatus.deniedForever:
        return _Blocked(
          icon: Icons.lock_outline,
          title: 'Localização bloqueada',
          message:
              'O acesso à localização foi negado. Abra as configurações do '
              'app, toque em Permissões > Localização e permita o acesso.',
          button: 'Abrir configurações',
          onPressed: _onAction,
        );
    }
  }
}

class _Blocked extends StatelessWidget {
  const _Blocked({
    required this.icon,
    required this.title,
    required this.message,
    required this.button,
    required this.onPressed,
  });

  final IconData icon;
  final String title;
  final String message;
  final String button;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Localizar imóvel',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
          child: Column(
            children: [
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 96,
                      height: 96,
                      decoration: const BoxDecoration(
                        color: Color(0xFFCFEFE9),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(icon, size: 44, color: EloDengueApp.navy),
                    ),
                    const SizedBox(height: 24),
                    Text(
                      title,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: EloDengueApp.navy,
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      message,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Color(0xFF4F6670),
                        fontSize: 15,
                        height: 1.45,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(
                width: double.infinity,
                height: 56,
                child: FilledButton(
                  onPressed: onPressed,
                  style: FilledButton.styleFrom(
                    backgroundColor: EloDengueApp.navy,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                  ),
                  child: Text(
                    button,
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
