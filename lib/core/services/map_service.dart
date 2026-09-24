import 'package:google_maps_flutter/google_maps_flutter.dart';

class MapService {
  GoogleMapController? _controller;

  void onMapCreated(GoogleMapController controller) {
    _controller = controller;
  }

  Future<void> animateTo(LatLng target, {double zoom = 16}) async {
    if (_controller == null) return;
    await _controller!.animateCamera(
      CameraUpdate.newCameraPosition(
        CameraPosition(target: target, zoom: zoom),
      ),
    );
  }

  Marker buildMarker({
    required String id,
    required LatLng position,
    String? title,
    BitmapDescriptor? icon,
    void Function()? onTap,
  }) {
    return Marker(
      markerId: MarkerId(id),
      position: position,
      infoWindow: InfoWindow(title: title),
      icon: icon ?? BitmapDescriptor.defaultMarker,
      onTap: onTap,
    );
  }

  void dispose() {
    _controller?.dispose();
    _controller = null;
  }
}
