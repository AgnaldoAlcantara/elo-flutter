import 'package:geolocator/geolocator.dart';

enum LocationStatus {
  checking,

  serviceDisabled,

  denied,

  deniedForever,

  granted,
}

class LocationService {
  LocationService._();

  static Future<LocationStatus> check() async {
    if (!await Geolocator.isLocationServiceEnabled()) {
      return LocationStatus.serviceDisabled;
    }
    return _fromPermission(await Geolocator.checkPermission());
  }

  static Future<LocationStatus> requestPermission() async {
    if (!await Geolocator.isLocationServiceEnabled()) {
      return LocationStatus.serviceDisabled;
    }
    return _fromPermission(await Geolocator.requestPermission());
  }

  static Future<void> openLocationSettings() =>
      Geolocator.openLocationSettings();

  static Future<void> openAppSettings() => Geolocator.openAppSettings();

  static Stream<ServiceStatus> get serviceStatusStream =>
      Geolocator.getServiceStatusStream();

  static Future<Position> currentPosition() => Geolocator.getCurrentPosition(
    locationSettings: const LocationSettings(
      accuracy: LocationAccuracy.best,
      timeLimit: Duration(seconds: 15),
    ),
  );

  static Future<Position?> lastKnownPosition() =>
      Geolocator.getLastKnownPosition();

  static LocationStatus _fromPermission(LocationPermission p) {
    switch (p) {
      case LocationPermission.whileInUse:
      case LocationPermission.always:
        return LocationStatus.granted;
      case LocationPermission.deniedForever:
        return LocationStatus.deniedForever;
      case LocationPermission.denied:
      case LocationPermission.unableToDetermine:
        return LocationStatus.denied;
    }
  }
}
