import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../../core/helper/date_time_helper.dart';
import '../../../../../core/model/trip_data.dart';
import '../../../../../core/resource/color_manager.dart';
import '../../../../../core/resource/font_manager.dart';
import '../../../../../core/resource/icon_manager.dart';
import '../../../../../core/resource/size_manager.dart';
import '../../../../../core/widget/container/decorated_container.dart';
import '../../../../../core/widget/text/app_text_widget.dart';

class ScheduleCard extends StatelessWidget {
  final TripData trip;

  const ScheduleCard({super.key, required this.trip});

  @override
  Widget build(BuildContext context) {
    return DecoratedContainer(
      padding: EdgeInsets.all(AppWidthManager.w3Point8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppTextWidget(
            text: "schedule".tr(),
            fontWeight: FontWeight.w600,
            fontSize: FontSizeManager.fs18,
            color: AppColorManager.darkMainColor,
          ),
          SizedBox(height: AppHeightManager.h1point8),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      SvgPicture.asset(AppIconManager.calendar),
                      SizedBox(width: AppWidthManager.w1),
                      AppTextWidget(
                        text: "date".tr(),
                        fontWeight: FontWeight.w600,
                        fontSize: FontSizeManager.fs16,
                        color: AppColorManager.darkMainColor,
                      ),
                    ],
                  ),
                  SizedBox(height: AppHeightManager.h1),
                  AppTextWidget(
                    text: DateTimeHelper.formatDateWithSlashBasedOnLang(date: trip.tripDate ?? ""),
                    fontSize: FontSizeManager.fs14,
                    color: AppColorManager.grey,
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      SvgPicture.asset(AppIconManager.clock),
                      SizedBox(width: AppWidthManager.w1),
                      AppTextWidget(
                        text: "time".tr(),
                        fontWeight: FontWeight.w600,
                        fontSize: FontSizeManager.fs16,
                        color: AppColorManager.darkMainColor,
                      ),
                    ],
                  ),
                  SizedBox(height: AppHeightManager.h1),
                  AppTextWidget(
                    text: trip.tripTime ?? "unknownTime".tr(),
                    fontSize: FontSizeManager.fs14,
                    color: AppColorManager.grey,
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
