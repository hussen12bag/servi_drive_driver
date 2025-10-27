import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../../../../../core/model/trip_data.dart';
import '../../../../../core/resource/color_manager.dart';
import '../../../../../core/resource/font_manager.dart';
import '../../../../../core/resource/size_manager.dart';
import '../../../../../core/widget/container/decorated_container.dart';
import '../../../../../core/widget/text/app_text_widget.dart';

class MapCard extends StatelessWidget {
  final TripData trip;

  const MapCard({super.key, required this.trip});

  @override
  Widget build(BuildContext context) {
    // Calculate center point between start and end locations
    final startLat = (trip.fromLat ?? 0.0).toDouble();
    final startLng = (trip.fromLng ?? 0.0).toDouble();
    final endLat = (trip.toLat ?? 0.0).toDouble();
    final endLng = (trip.toLng ?? 0.0).toDouble();
    
    final centerLat = (startLat + endLat) / 2;
    final centerLng = (startLng + endLng) / 2;

    return DecoratedContainer(
      padding: EdgeInsets.all(AppWidthManager.w3Point8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppTextWidget(
            text: "mapView".tr(),
            fontWeight: FontWeight.w600,
            fontSize: FontSizeManager.fs18,
            color: AppColorManager.darkMainColor,
          ),
          SizedBox(height: AppHeightManager.h1point8),
          
          Container(
            height: AppHeightManager.h25,
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: AppColorManager.borderGrey),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: GoogleMap(
                initialCameraPosition: CameraPosition(
                  target: LatLng(centerLat, centerLng),
                  zoom: 12.0,
                ),
                markers: {
                  Marker(
                    markerId: const MarkerId('start'),
                    position: LatLng(startLat, startLng),
                    infoWindow: InfoWindow(
                      title: "from".tr(),
                      snippet: "${startLat.toStringAsFixed(4)}, ${startLng.toStringAsFixed(4)}",
                    ),
                    icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueGreen),
                  ),
                  Marker(
                    markerId: const MarkerId('end'),
                    position: LatLng(endLat, endLng),
                    infoWindow: InfoWindow(
                      title: "to".tr(),
                      snippet: "${endLat.toStringAsFixed(4)}, ${endLng.toStringAsFixed(4)}",
                    ),
                    icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed),
                  ),
                },
                polylines: {
                  Polyline(
                    polylineId: const PolylineId('route'),
                    points: [
                      LatLng(startLat.toDouble(), startLng.toDouble()),
                      LatLng(endLat.toDouble(), endLng.toDouble()),
                    ],
                    color: AppColorManager.lightMainColor,
                    width: 3,
                  ),
                },
                mapType: MapType.normal,
                myLocationEnabled: false,
                myLocationButtonEnabled: false,
                zoomControlsEnabled: false,
                mapToolbarEnabled: false,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
