import 'package:Ads_app/core/colors/app_colors.dart';
import 'package:Ads_app/core/extensions/responsive_extension.dart';
import 'package:Ads_app/core/translation/translation_service.dart';
import 'package:Ads_app/features/add_ad/widgets/ad_controls.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class AdLocationPicker extends StatefulWidget {
  const AdLocationPicker({super.key, required this.onSelected, this.selected});
  final LatLng? selected;
  final ValueChanged<LatLng> onSelected;

  @override
  State<AdLocationPicker> createState() => _AdLocationPickerState();
}

class _AdLocationPickerState extends State<AdLocationPicker> {
  // مركز عرض بس؛ ما بينبعت إلا إذا المستخدم اعتمده.
  late LatLng center = widget.selected ?? const LatLng(33.5138, 36.2765);
  GoogleMapController? mapController;

  @override
  void didUpdateWidget(covariant AdLocationPicker oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.selected != null && widget.selected != oldWidget.selected) {
      center = widget.selected!;
      mapController?.animateCamera(CameraUpdate.newLatLng(center));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(12.r(context)),
          child: SizedBox(
            height: 230.h(context),
            child: GoogleMap(
              initialCameraPosition: CameraPosition(target: center, zoom: 13),
              onMapCreated: (value) => mapController = value,
              onCameraMove: (position) => center = position.target,
              onTap: widget.onSelected,
              zoomControlsEnabled: true,
              markers: {
                if (widget.selected != null)
                  Marker(
                    markerId: const MarkerId('ad_location'),
                    position: widget.selected!,
                    draggable: true,
                    onDragEnd: widget.onSelected,
                  ),
              },
            ),
          ),
        ),
        SizedBox(height: 10.h(context)),
        AdActionButton(
          text: translation('ad_use_map_center'),
          onPressed: () => widget.onSelected(center),
        ),
      ],
    );
  }

  @override
  void dispose() {
    mapController?.dispose();
    super.dispose();
  }
}
