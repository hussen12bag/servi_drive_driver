import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:servi_drive_driver/core/widget/app_bar/main_app_bar.dart';

import '../../../../../core/resource/color_manager.dart';
import '../../../../../core/resource/font_manager.dart';
import '../../../../../core/resource/size_manager.dart';
import '../../../../../core/resource/cubit_status_manager.dart';
import '../../../../../core/widget/button/main_app_button.dart';
import '../../../../../core/widget/loading/app_circular_progress_widget.dart';
import '../../../../../core/widget/snack_bar/note_message.dart';
import '../../../../../core/widget/text/app_text_widget.dart';
import '../../../../../core/widget/dialog/make_offer_dialog.dart';
import '../cubit/trip_details_cubit/trip_details_cubit.dart';
import '../cubit/trip_details_cubit/trip_details_state.dart';
import '../widget/location_details_card.dart';
import '../widget/map_card.dart';
import '../widget/passenger_info_card.dart';
import '../widget/schedule_card.dart';
import '../widget/trip_details_card.dart';

class TripDetailsScreen extends StatefulWidget {
  final String tripId;

  const TripDetailsScreen({super.key, required this.tripId});

  @override
  State<TripDetailsScreen> createState() => _TripDetailsScreenState();
}

class _TripDetailsScreenState extends State<TripDetailsScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<TripDetailsCubit>().getTripDetails(
        context: context,
        tripId: widget.tripId,
      );
    });
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
   appBar: MainAppBar(title: "tripDetails".tr()),
      body: BlocConsumer<TripDetailsCubit, TripDetailsState>(
        listener: (context, state) {
          if (state.status == CubitStatus.error) {
            NoteMessage.showErrorSnackBar(
              context: context,
              text: state.error,
            );
          }
        },
        builder: (context, state) {
          if (state.status == CubitStatus.loading) {
            return const Center(child: AppCircularProgressWidget());
          }

          if (state.trip == null) {
            return Center(
              child: AppTextWidget(
                text: "tripNotFound".tr(),
                fontSize: FontSizeManager.fs16,
                color: AppColorManager.grey,
              ),
            );
          }

          final trip = state.trip!;

          return SingleChildScrollView(
            padding: EdgeInsets.all(AppWidthManager.w3Point8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                PassengerInfoCard(trip: trip),
                SizedBox(height: AppHeightManager.h2),
                TripDetailsCard(trip: trip),
                SizedBox(height: AppHeightManager.h2),
                MapCard(trip: trip),
                SizedBox(height: AppHeightManager.h2),
                LocationDetailsCard(trip: trip),
                SizedBox(height: AppHeightManager.h2),
                ScheduleCard(trip: trip),
                SizedBox(height: AppHeightManager.h3),
                MainAppButton(
                  alignment: Alignment.center,
                  height: AppHeightManager.h6,
                  color: AppColorManager.mainColor,
                  width: AppWidthManager.w100,
                  onTap: () {
                    showMakeOfferDialog(
                      context: context,
                      tripId: trip.id ?? '',
                      tripBudget: trip.budget ?? 0,
                    );
                  },
                  child: AppTextWidget(
                    text: "makeOffer".tr(),
                    color: AppColorManager.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: AppHeightManager.h2),
              ],
            ),
          );
        },
      ),
    );
  }
}
