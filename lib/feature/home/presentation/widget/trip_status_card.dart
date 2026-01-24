import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../core/model/trip_data.dart';
import '../../../../core/resource/enum_manager.dart';
import '../../../../core/resource/font_manager.dart';
import '../../../../core/resource/size_manager.dart';
import '../../../../core/widget/container/decorated_container.dart';
import '../../../../core/widget/text/app_text_widget.dart';
import '../../../../core/widget/text/status_text.dart';

class TripStatusCard extends StatelessWidget {
  final TripData trip;

  const TripStatusCard({super.key, required this.trip});

  @override
  Widget build(BuildContext context) {
    return DecoratedContainer(
      padding: EdgeInsets.all(AppWidthManager.w3Point8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          AppTextWidget(
            text: trip.routeId?.getLocalizedRouteName(
              context.locale.languageCode
            ) ?? "",
            fontWeight: FontWeight.w700,
            fontSize: FontSizeManager.fs20,
          ),
          StatusText(
            color: EnumManager.getTripStatusColor(trip.status),
            text: EnumManager.getTripStatusText(trip.status),
          ),
        ],
      ),
    );
  }
}
