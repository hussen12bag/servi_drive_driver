import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:servi_drive_driver/core/storage/shared/shared_pref.dart';
import 'package:servi_drive_driver/feature/auth/presentation/cubit/login/login_cubit.dart';
import 'package:servi_drive_driver/feature/auth/presentation/screen/login_screen.dart';
 import 'package:servi_drive_driver/feature/home/presentation/cubit/pending_trips_cubit/pending_trips_cubit.dart';
import 'package:servi_drive_driver/feature/home/presentation/cubit/trip_details_cubit/trip_details_cubit.dart';
 import 'package:servi_drive_driver/feature/home/presentation/screen/trip_details_screen.dart';
import 'package:servi_drive_driver/feature/intro/screen/splash_screen.dart';
import 'package:servi_drive_driver/feature/main/presentation/screen/main_bottom_app_bar.dart';
import 'package:servi_drive_driver/feature/more/presentation/cubit/edit_profile_cubit/edit_profile_cubit.dart';
import 'package:servi_drive_driver/feature/more/presentation/cubit/get_profile_cubit/get_profile_cubit.dart';
import 'package:servi_drive_driver/feature/more/presentation/cubit/upload_profile_image_cubit/upload_profile_image_cubit.dart';
import 'package:servi_drive_driver/feature/more/presentation/screen/edit_profile_screen.dart';
import 'package:servi_drive_driver/feature/more/presentation/screen/more_screen.dart';
import '../core/navigation/fade_builder_route.dart';
import '../core/navigation/slid_up_builder_route.dart';
 import '../feature/home/presentation/screen/driver_home_screen.dart';
import '../core/injection/injection_container.dart' as di;

abstract class RouteNamedScreens {
  static String init = splash;
  static const String driverHome = "/driver-home";
  static const String login = "/login";
  static const String tripDetails = "/trip-details";
  static const String splash = "/splash";
  static const String main = "/main";
  static const String editProfile = "/edit-profile";
  static const String myTrips = "/my-trips";
  static const String more = "/more";
}

abstract class AppRouter {
  // ignore: body_might_complete_normally_nullable
  static Route? onGenerateRoute(RouteSettings settings) {
    final argument = settings.arguments;
    switch (settings.name) {
      case RouteNamedScreens.login:
        CurrentRoute.currentRouteName = RouteNamedScreens.login;
        return FadeBuilderRoute(
          page: MultiBlocProvider(
            providers: [
              BlocProvider(create: (context) => di.sl<LoginCubit>()),
            ],
            child: LoginScreen(),
          ),
        );
      case RouteNamedScreens.main:
        CurrentRoute.currentRouteName = RouteNamedScreens.main;
        return FadeBuilderRoute(
          page: MultiBlocProvider(
            providers: [
              BlocProvider(
                create: (context) => di.sl<EditProfileCubit>()
               ),
              BlocProvider(
                create: (context) => di.sl<UploadProfileImageCubit>()
               ),
                BlocProvider(
                create: (context) =>
                    di.sl<GetProfileCubit>()..getProfile(context: context),
              ),

             
              BlocProvider(
                create: (context) => di.sl<PendingTripsCubit>()
                  ..getPendingTrips(
                      context: context, isUrgent: false, status: const [1]),
              ),
            ],
            child: MainAppBottomAppBar(),
          ),
        );
      case RouteNamedScreens.splash:
        CurrentRoute.currentRouteName = RouteNamedScreens.splash;
        return FadeBuilderRoute(
          page: SplashScreen(),
        );
      case RouteNamedScreens.driverHome:
        CurrentRoute.currentRouteName = RouteNamedScreens.driverHome;
        return FadeBuilderRoute(
          page: MultiBlocProvider(
            providers: [
              
              BlocProvider(
                create: (context) => di.sl<PendingTripsCubit>()
                  ..getPendingTrips(
                      context: context, isUrgent: false, status: const [1, 2]),
              ),
            ],
            child: DriverHomeScreen(),
          ),
        );
      case RouteNamedScreens.tripDetails:
        CurrentRoute.currentRouteName = RouteNamedScreens.tripDetails;
        final tripId = argument as String;
        return FadeBuilderRoute(
          page: BlocProvider(
            create: (context) => di.sl<TripDetailsCubit>(),
            child: TripDetailsScreen(tripId: tripId),
          ),
        );
      case RouteNamedScreens.editProfile:
        CurrentRoute.currentRouteName = RouteNamedScreens.editProfile;
        return FadeBuilderRoute(
          page: MultiBlocProvider(
            providers: [
              BlocProvider(
                create: (context) => di.sl<GetProfileCubit>()..getProfile(context: context),
              ),
              BlocProvider(
                create: (context) => di.sl<EditProfileCubit>(),
              ),
            ],
            child: EditProfileScreen(),
          ),
        );
      // case RouteNamedScreens.myTrips:
      //   CurrentRoute.currentRouteName = RouteNamedScreens.myTrips;
      //   return FadeBuilderRoute(
      //     page: MyTripsScreen(),
      //   );
      case RouteNamedScreens.more:
        CurrentRoute.currentRouteName = RouteNamedScreens.more;
        return FadeBuilderRoute(
          page: MultiBlocProvider(
            providers: [
              BlocProvider(
                create: (context) =>
                    di.sl<GetProfileCubit>()..getProfile(context: context),
              ),
              BlocProvider(
                create: (context) => di.sl<UploadProfileImageCubit>()
                  
              ),
              BlocProvider(
                create: (context) => di.sl<EditProfileCubit>()
               ),
            ],
            child: MoreScreen(),
          ),
        );
    }

    return SlidUpBuilderRoute(page: Scaffold());
  }
}

abstract class CurrentRoute {
  static String? currentRouteName;

  CurrentRoute({required String currentRouteName});
}
//
