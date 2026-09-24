import 'package:location/location.dart';

class LocationService {
  final Location _location = Location();

  Future<bool> isServiceEnabled() async {
    bool serviceEnabled = await _location.serviceEnabled();
    if (!serviceEnabled) {
      serviceEnabled = await _location.requestService();
    }
    return serviceEnabled;
  }

  Future<bool> hasPermission() async {
    PermissionStatus permissionStatus = await _location.hasPermission();
    if (permissionStatus == PermissionStatus.denied) {
      permissionStatus = await _location.requestPermission();
    }
    return permissionStatus == PermissionStatus.granted ||
        permissionStatus == PermissionStatus.grantedLimited;
  }

  Future<LocationData?> getCurrentLocation() async {
    try {
      final serviceEnabled = await isServiceEnabled();
      if (!serviceEnabled) return null;

      final permissionGranted = await hasPermission();
      if (!permissionGranted) return null;

      return await _location.getLocation();
    } catch (e) {
      print(e.toString());
      return null;
    }
  }

  Stream<LocationData> getLocationStream() {
    return _location.onLocationChanged;
  }

  Future<void> changeSettings({
    LocationAccuracy accuracy = LocationAccuracy.high,
    int intervalMs = 1000,
    double distanceFilter = 5,
  }) async {
    await _location.changeSettings(
      accuracy: accuracy,
      interval: intervalMs,
      distanceFilter: distanceFilter,
    );
  }
}
