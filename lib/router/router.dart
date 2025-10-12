import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../core/navigation/fade_builder_route.dart';
import '../core/navigation/slid_up_builder_route.dart';
import '../feature/feature/home/presentation/cubit/driver_home_cubit.dart';
import '../feature/feature/home/presentation/screen/driver_home_screen.dart';
import '../core/injection/injection_container.dart' as di;

abstract class RouteNamedScreens {
  static String init = driverHome;
  static const String driverHome = "/driver-home";
}

abstract class AppRouter {
  // ignore: body_might_complete_normally_nullable
  static Route? onGenerateRoute(RouteSettings settings) {
    final argument = settings.arguments;
    switch (settings.name) {
      case RouteNamedScreens.driverHome:
        CurrentRoute.currentRouteName = RouteNamedScreens.driverHome;
        return FadeBuilderRoute(
          page: MultiBlocProvider(
            providers: [
              // BlocProvider(
              //   create: (context) =>
              //   di.sl<GetProfileCubit>()
              //     ..getProfile(context: context),
              // ),
              BlocProvider(
                create: (context) =>
                di.sl<DriverHomeCubit>()
                  ..fetchAvailableTrips(
                      context: context, isUrgent: true, status: const [1, 2]),
              ),
            ],
            child: DriverHomeScreen(),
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
