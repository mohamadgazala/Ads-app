import 'package:Ads_app/shared/widgets/app_map_widget.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class MapScreen extends StatelessWidget {
  const MapScreen({super.key, this.onLocationSelected});

  final ValueChanged<LatLng>? onLocationSelected;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: AppMapWidget(
          allowPickLocation: true,
          onLocationSelected: (LatLng location) {
            debugPrint('${location.latitude}, ${location.longitude}');
            onLocationSelected?.call(location);
          },
        ),
      ),
    );
  }
}
