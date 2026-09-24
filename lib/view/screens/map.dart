import 'package:flutter/material.dart';
import 'package:Ads_app/shared/widget/app_map_.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class MapSample extends StatefulWidget {
  const MapSample({super.key});

  @override
  State<MapSample> createState() => MapSampleState();
}

class MapSampleState extends State<MapSample> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        alignment: Alignment.center,
        child: AppMapWidget(
          allowPickLocation: true,
          onLocationSelected: (LatLng location) {
            print('${location.latitude}, ${location.longitude}');
          },
        ),
      ),
    );
  }
}
