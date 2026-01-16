import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:servi_drive_driver/core/resource/cubit_status_manager.dart';
import 'package:servi_drive_driver/core/resource/size_manager.dart';
import 'package:servi_drive_driver/core/widget/empty/empty_widget.dart';
import 'package:servi_drive_driver/core/widget/loading/app_circular_progress_widget.dart';
import 'package:servi_drive_driver/core/widget/snack_bar/note_message.dart';

import '../cubit/get_profile_cubit/get_profile_cubit.dart';
import '../cubit/pending_trips_cubit/pending_trips_cubit.dart';
import '../cubit/pending_trips_cubit/pending_trips_state.dart';
import '../widget/driver_home_app_bar.dart';
import '../widget/my_trip_card.dart';
import '../widget/trip_tab_bar.dart';

class DriverHomeScreen extends StatefulWidget {
  const DriverHomeScreen({super.key});

  @override
  State<DriverHomeScreen> createState() => _DriverHomeScreenState();
}

class _DriverHomeScreenState extends State<DriverHomeScreen> {
  final ScrollController scrollController = ScrollController();
  int selectTabBarIndex = 0;
  @override
  void initState() {
    super.initState();
    scrollController.addListener(onScroll);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<PendingTripsCubit>().getPendingTrips(
        context: context,
        isUrgent: selectTabBarIndex == 1,
        status: const [1],
      );
    });
  }

  @override
  void dispose() {
    scrollController.dispose();
    super.dispose();
  }

  void onScroll() {
    if (scrollController.position.pixels >=
        scrollController.position.maxScrollExtent - 200) {
      context
          .read<PendingTripsCubit>()
          .loadMore(context: context, isUrgent: selectTabBarIndex == 1);
    }
  }

  void onTabChanged(int tabIndex) {
    setState(() {
      selectTabBarIndex = tabIndex;
    });
    context.read<PendingTripsCubit>().refresh(
      context: context,
      isUrgent: tabIndex == 1,
      status: const [1],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocConsumer<PendingTripsCubit, PendingTripsState>(
        listener: (context, state) {
          if (state.status == CubitStatus.error) {
            NoteMessage.showErrorSnackBar(
              context: context,
              text: state.error,
            );
          }
        },
        builder: (context, state) {
          return RefreshIndicator(
            onRefresh: () async {
              context.read<GetProfileCubit>().getProfile(context: context);
              context
                  .read<PendingTripsCubit>()
                  .refresh(context: context, isUrgent: selectTabBarIndex == 1, status: const [1]);
            },
            child: SingleChildScrollView(
              controller: scrollController,
              physics: AlwaysScrollableScrollPhysics(),
              child: Column(
                children: [
                  Column(
                    children: [
                      DriverHomeAppBar(),
                      TripTabBar(
                        onTapChanged: onTabChanged,
                      )
                    ],
                  ),
                  if (state.status == CubitStatus.loading &&
                      state.trips.isEmpty)
                    Padding(
                      padding:
                          EdgeInsets.symmetric(vertical: AppHeightManager.h10),
                      child: const Center(child: AppCircularProgressWidget()),
                    ),
                  if (state.trips.isEmpty &&
                      state.status == CubitStatus.success)
                    Padding(
                      padding:  EdgeInsets.only(top: AppHeightManager.h15),
                      child: EmptyWidget(
                        title: "noTrips".tr(),
                        subTitle: "thereAreNoTrips".tr(),
                      ),
                    ),
                  if (state.trips.isNotEmpty) ...[
                    ...List.generate(state.trips.length, (index) {
                      final trip = state.trips[index];
                      return Padding(
                        padding: EdgeInsets.symmetric(
                            horizontal: AppWidthManager.w3Point8),
                        child: MyTripCard(
                          trip: trip,
                          isActiveTrip: true,
                        ),
                      );
                    }),
                    if (!state.hasReachedMax)
                      Padding(
                        padding: EdgeInsets.all(AppHeightManager.h2),
                        child: const Center(child: AppCircularProgressWidget()),
                      ),
                  ],
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
