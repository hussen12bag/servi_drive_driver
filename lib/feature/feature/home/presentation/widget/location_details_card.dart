import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../../core/model/trip_data.dart';
import '../../../../../core/resource/color_manager.dart';
import '../../../../../core/resource/font_manager.dart';
import '../../../../../core/resource/size_manager.dart';
import '../../../../../core/widget/container/decorated_container.dart';
import '../../../../../core/widget/text/app_text_widget.dart';

class LocationDetailsCard extends StatelessWidget {
  final TripData trip;

  const LocationDetailsCard({super.key, required this.trip});

  @override
  Widget build(BuildContext context) {
    return DecoratedContainer(
      padding: EdgeInsets.all(AppWidthManager.w3Point8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppTextWidget(
            text: "locationDetails".tr(),
            fontWeight: FontWeight.w600,
            fontSize: FontSizeManager.fs18,
            color: AppColorManager.darkMainColor,
          ),
          SizedBox(height: AppHeightManager.h1point8),

          // From Location
          Row(
            children: [
              Container(
                width: AppWidthManager.w1,
                height: AppHeightManager.h6,
                color: AppColorManager.lightMainColor,
              ),
              SizedBox(width: AppWidthManager.w2),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppTextWidget(
                      text: "from".tr(),
                      fontWeight: FontWeight.w600,
                      fontSize: FontSizeManager.fs16,
                      color: AppColorManager.darkMainColor,
                    ),
                    AppTextWidget(
                      text: "${trip.fromLat?.toStringAsFixed(4) ?? '0.0000'}, ${trip.fromLng?.toStringAsFixed(4) ?? '0.0000'}",
                      fontSize: FontSizeManager.fs14,
                      color: AppColorManager.grey,
                    ),
                  ],
                ),
              ),
            ],
          ),

          SizedBox(height: AppHeightManager.h2),

          // To Location
          Row(
            children: [
              Container(
                width: AppWidthManager.w1,
                height: AppHeightManager.h6,
                color: AppColorManager.green,
              ),
              SizedBox(width: AppWidthManager.w2),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppTextWidget(
                      text: "to".tr(),
                      fontWeight: FontWeight.w600,
                      fontSize: FontSizeManager.fs16,
                      color: AppColorManager.darkMainColor,
                    ),
                    AppTextWidget(
                      text: "${trip.toLat?.toStringAsFixed(4) ?? '0.0000'}, ${trip.toLng?.toStringAsFixed(4) ?? '0.0000'}",
                      fontSize: FontSizeManager.fs14,
                      color: AppColorManager.grey,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
