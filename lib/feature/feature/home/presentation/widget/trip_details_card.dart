import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../../core/model/trip_data.dart';
import '../../../../../core/resource/color_manager.dart';
import '../../../../../core/resource/font_manager.dart';
import '../../../../../core/resource/icon_manager.dart';
import '../../../../../core/resource/size_manager.dart';
import '../../../../../core/widget/container/decorated_container.dart';
import '../../../../../core/widget/text/app_text_widget.dart';

class TripDetailsCard extends StatelessWidget {
  final TripData trip;

  const TripDetailsCard({super.key, required this.trip});

  @override
  Widget build(BuildContext context) {
    return DecoratedContainer(
      padding: EdgeInsets.all(AppWidthManager.w3Point8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppTextWidget(
            text: "tripDetailsInfo".tr(),
            fontWeight: FontWeight.w600,
            fontSize: FontSizeManager.fs18,
            color: AppColorManager.darkMainColor,
          ),
          SizedBox(height: AppHeightManager.h1point8),

          // Travelers and Budget
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  SvgPicture.asset(AppIconManager.person),
                  SizedBox(width: AppWidthManager.w1),
                  AppTextWidget(
                    text: "${trip.numberOfTravelers ?? 0} ${"travellers".tr()}",
                    fontWeight: FontWeight.w600,
                    fontSize: FontSizeManager.fs16,
                    color: AppColorManager.darkMainColor,
                  ),
                ],
              ),
              AppTextWidget(
                text: "\$${trip.budget ?? 0}",
                fontWeight: FontWeight.w700,
                fontSize: FontSizeManager.fs18,
                color: AppColorManager.lightMainColor,
              ),
            ],
          ),

          SizedBox(height: AppHeightManager.h2),

          // Luggage Count
          if (trip.luggageCount != null && trip.luggageCount! > 0)
            Row(
              children: [
                SvgPicture.asset(AppIconManager.warning),
                SizedBox(width: AppWidthManager.w1),
                AppTextWidget(
                  text: "${trip.luggageCount} ${"luggageItems".tr()}",
                  fontWeight: FontWeight.w600,
                  fontSize: FontSizeManager.fs16,
                  color: AppColorManager.darkMainColor,
                ),
              ],
            ),

          SizedBox(height: AppHeightManager.h2),

          // Urgent Trip Indicator
          if (trip.isUrgent == true)
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: AppWidthManager.w2,
                vertical: AppHeightManager.h1,
              ),
              decoration: BoxDecoration(
                color: AppColorManager.red.withOpacity(0.1),
                borderRadius: BorderRadius.circular(4),
                border: Border.all(color: AppColorManager.red),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.priority_high,
                    color: AppColorManager.red,
                    size: 16,
                  ),
                  SizedBox(width: AppWidthManager.w1),
                  AppTextWidget(
                    text: "urgentTrip".tr(),
                    fontWeight: FontWeight.w600,
                    fontSize: FontSizeManager.fs14,
                    color: AppColorManager.red,
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
