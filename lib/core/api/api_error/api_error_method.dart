import 'package:flutter/cupertino.dart';

import '../../storage/shared/shared_pref.dart';

abstract class ApiErrorMethod {
  static void invalidSessionToken({required BuildContext context}) {
    AppSharedPreferences.cashToken(token: "");

    AppSharedPreferences.clear();
    // Navigator.of(context).pushNamedAndRemoveUntil(
    //   RouteNamedScreens.login,
    //   (route) => false,
    // );
  }
}
