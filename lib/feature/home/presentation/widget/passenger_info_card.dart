import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../core/model/trip_data.dart';
import '../../../../core/resource/color_manager.dart';
import '../../../../core/resource/font_manager.dart';
import '../../../../core/resource/image_manager.dart';
import '../../../../core/resource/size_manager.dart';
import '../../../../core/widget/container/decorated_container.dart';
import '../../../../core/widget/image/main_image_widget.dart';
import '../../../../core/widget/text/app_text_widget.dart';

class PassengerInfoCard extends StatelessWidget {
  final TripData trip;

  const PassengerInfoCard({super.key, required this.trip});

  @override
  Widget build(BuildContext context) {
    return DecoratedContainer(
      padding: EdgeInsets.all(AppWidthManager.w3Point8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppTextWidget(
            text: "passengerInformation".tr(),
            fontWeight: FontWeight.w600,
            fontSize: FontSizeManager.fs18,
            color: AppColorManager.darkMainColor,
          ),
          SizedBox(height: AppHeightManager.h1point8),
          Row(
            children: [
              Container(
                clipBehavior: Clip.antiAliasWithSaveLayer,
                height: AppWidthManager.w12,
                width: AppWidthManager.w12,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColorManager.darkMainColor,
                ),
                child: MainImageWidget(
                  imageUrl: trip.passengerId?.image ?? '',
                  imagePath: AppImageManager.placeholder,
                ),
              ),
              SizedBox(width: AppWidthManager.w1Point8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppTextWidget(
                      text: trip.passengerId?.fullName ?? "unknownPassenger".tr(),
                      fontWeight: FontWeight.w600,
                      fontSize: FontSizeManager.fs16,
                      color: AppColorManager.darkMainColor,
                    ),
                    AppTextWidget(
                      text: trip.passengerId?.phoneNumber ?? "",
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
