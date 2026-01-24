import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/resource/font_manager.dart';
import '../../../../core/resource/size_manager.dart';
import '../../../../core/widget/container/decorated_container.dart';
import '../../../../core/widget/text/app_text_widget.dart';
import '../../../../../core/resource/color_manager.dart';
import '../../../../core/resource/cubit_status_manager.dart';
import '../../../home/presentation/cubit/pending_trips_cubit/pending_trips_cubit.dart';
import '../../../home/presentation/cubit/pending_trips_cubit/pending_trips_state.dart';
import '../../../home/presentation/widget/my_trip_card.dart';
import '../../../../core/injection/injection_container.dart' as di;

class TripOffersStatistics extends StatefulWidget {
    TripOffersStatistics({super.key});

  @override
  State<TripOffersStatistics> createState() => _TripOffersStatisticsState();
}

class _TripOffersStatisticsState extends State<TripOffersStatistics> {
  // Mock data - replace with actual data
  final int activeTripsCount = 0;
  final int totalTicketCount = 0;
  final int totalOfferCount = 0;
  final int acceptOfferCount = 0;

  late final PendingTripsCubit _tripsCubit;

  @override
  void initState() {
    super.initState();
    // Create a new cubit instance for this screen
    _tripsCubit = di.sl<PendingTripsCubit>();
    // Fetch trips with accepted offers
    _tripsCubit.getPendingTrips(
      context: context,
      isUrgent: false,
      hasAcceptedOffer: true,
    );
  }

  @override
  void dispose() {
    _tripsCubit.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:   EdgeInsets.all(AppWidthManager.w3Point8),
      child: Column(
        children: [
          
          SizedBox(height: AppHeightManager.h5),
          Row(
            children: [
              Expanded(
                child: DecoratedContainer(
                  alignment: Alignment.center,
                  height: AppHeightManager.h16,
                  padding: EdgeInsets.all(AppWidthManager.w3Point8),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          CircleAvatar(
                            backgroundColor: const Color(0xFF2196F3),
                            child: Icon(
                              Icons.directions_car,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: AppHeightManager.h06,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          AppTextWidget(
                            text: activeTripsCount.toString(),
                            fontSize: FontSizeManager.fs18,
                            fontWeight: FontWeight.w700,
                            color: const Color(0xFF1976D2),
                          ),
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          AppTextWidget(
                            text: "activeTrips".tr(),
                            fontSize: FontSizeManager.fs14,
                            fontWeight: FontWeight.w500,
                            color: AppColorManager.grey,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(
                width: AppWidthManager.w3Point8,
              ),
              Expanded(
                child: DecoratedContainer(
                  alignment: Alignment.center,
                  padding: EdgeInsets.all(AppWidthManager.w3Point8),
                  height: AppHeightManager.h16,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          CircleAvatar(
                            backgroundColor: AppColorManager.orange,
                            child: Icon(
                              Icons.confirmation_number,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: AppHeightManager.h06,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          AppTextWidget(
                            text: totalTicketCount.toString(),
                            fontSize: FontSizeManager.fs18,
                            fontWeight: FontWeight.w700,
                            color: AppColorManager.orange,
                          ),
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          AppTextWidget(
                            text: "totalTicket".tr(),
                            fontSize: FontSizeManager.fs14,
                            fontWeight: FontWeight.w500,
                            color: AppColorManager.grey,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          SizedBox(
            height: AppHeightManager.h1point8,
          ),
          Row(
            children: [
              Expanded(
                child: DecoratedContainer(
                  alignment: Alignment.center,
                  height: AppHeightManager.h16,
                  padding: EdgeInsets.all(AppWidthManager.w3Point8),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          CircleAvatar(
                            backgroundColor: AppColorManager.green,
                            child: Icon(
                              Icons.local_offer,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: AppHeightManager.h06,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          AppTextWidget(
                            text: totalOfferCount.toString(),
                            fontSize: FontSizeManager.fs18,
                            fontWeight: FontWeight.w700,
                            color: AppColorManager.green,
                          ),
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          AppTextWidget(
                            text: "totalOffer".tr(),
                            fontSize: FontSizeManager.fs14,
                            fontWeight: FontWeight.w500,
                            color: AppColorManager.grey,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(
                width: AppWidthManager.w3Point8,
              ),
              Expanded(
                child: DecoratedContainer(
                  padding: EdgeInsets.all(AppWidthManager.w3Point8),
                  alignment: Alignment.center,
                  height: AppHeightManager.h16,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          CircleAvatar(
                            backgroundColor: Colors.deepPurpleAccent,
                            child: Icon(
                              Icons.check_circle_outline,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: AppHeightManager.h06,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          AppTextWidget(
                            text: acceptOfferCount.toString(),
                            fontSize: FontSizeManager.fs18,
                            fontWeight: FontWeight.w700,
                            color: Colors.deepPurpleAccent,
                          ),
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          AppTextWidget(
                            text: "acceptOffer".tr(),
                            fontSize: FontSizeManager.fs14,
                            fontWeight: FontWeight.w500,
                            color: AppColorManager.grey,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: AppHeightManager.h4),
          // Active Trips Section
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              AppTextWidget(
                text: "tripsWithAcceptedOffers".tr(),
                fontSize: FontSizeManager.fs18,
                fontWeight: FontWeight.w700,
                color: AppColorManager.darkMainColor,
              ),
            ],
          ),
          SizedBox(height: AppHeightManager.h2),
          // Active Trips List with BlocBuilder
          BlocBuilder<PendingTripsCubit, PendingTripsState>(
            bloc: _tripsCubit,
            builder: (context, state) {
              if (state.status == CubitStatus.loading && state.trips.isEmpty) {
                return Center(
                  child: Padding(
                    padding: EdgeInsets.all(AppHeightManager.h5),
                    child: CircularProgressIndicator(
                      color: AppColorManager.mainColor,
                    ),
                  ),
                );
              }

              if (state.status == CubitStatus.error) {
                return Center(
                  child: Padding(
                    padding: EdgeInsets.all(AppHeightManager.h5),
                    child: AppTextWidget(
                      text: state.error,
                      color: AppColorManager.red,
                      fontSize: FontSizeManager.fs16,
                      textAlign: TextAlign.center,
                    ),
                  ),
                );
              }

              if (state.trips.isEmpty) {
                return Center(
                  child: Padding(
                    padding: EdgeInsets.all(AppHeightManager.h5),
                    child: AppTextWidget(
                      text: "noTripsWithAcceptedOffers".tr(),
                      color: AppColorManager.textGrey,
                      fontSize: FontSizeManager.fs16,
                    ),
                  ),
                );
              }

              return ListView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: state.trips.length,
                itemBuilder: (context, index) {
                  return MyTripCard(
                    trip: state.trips[index],
                    isActiveTrip: true,
                  );
                },
              );
            },
          ),
        ],
      ),
    );
  }
}