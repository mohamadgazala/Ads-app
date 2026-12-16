import 'package:Ads_app/core/services/location_service.dart';
import 'package:Ads_app/core/services/map_service.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class AppMapWidget extends StatefulWidget {
  final LatLng? initialLocation;
  final double height;
  final double width;
  final bool allowPickLocation;
  final ValueChanged<LatLng>? onLocationSelected;

  const AppMapWidget({
    super.key,
    this.initialLocation,
    this.height = 300,
    this.width = double.infinity,
    this.allowPickLocation = false,
    this.onLocationSelected,
  });

  @override
  State<AppMapWidget> createState() => _AppMapWidgetState();
}

class _AppMapWidgetState extends State<AppMapWidget> {
  final LocationService _locationService = LocationService();
  final MapService _mapService = MapService();

  LatLng? _selectedLocation;
  bool _isLoading = true;

  static const LatLng _fallbackLocation = LatLng(31.9539, 35.9106);

  @override
  void initState() {
    super.initState();
    _initLocation();
  }

  Future<void> _initLocation() async {
    if (widget.initialLocation != null) {
      setState(() {
        _selectedLocation = widget.initialLocation;
        _isLoading = false;
      });
      return;
    }

    final locationData = await _locationService.getCurrentLocation();
    if (!mounted) return;

    setState(() {
      _selectedLocation =
          (locationData?.latitude != null && locationData?.longitude != null)
              ? LatLng(locationData!.latitude!, locationData.longitude!)
              : _fallbackLocation;
      _isLoading = false;
    });
  }

  void _onMapTap(LatLng position) {
    if (!widget.allowPickLocation) return;
    setState(() => _selectedLocation = position);
    widget.onLocationSelected?.call(position);
  }

  @override
  void dispose() {
    _mapService.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading || _selectedLocation == null) {
      return SizedBox(
        height: widget.height,
        width: widget.width,
        child: const Center(child: CircularProgressIndicator()),
      );
    }

    return SizedBox(
      height: widget.height,
      width: widget.width,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: GoogleMap(
          initialCameraPosition: CameraPosition(
            target: _selectedLocation!,
            zoom: 16,
          ),
          onMapCreated: _mapService.onMapCreated,
          onTap: _onMapTap,
          myLocationEnabled: true,
          myLocationButtonEnabled: true,
          markers: {
            _mapService.buildMarker(
              id: 'selected_location',
              position: _selectedLocation!,
            ),
          },
        ),
      ),
    );
  }
}
