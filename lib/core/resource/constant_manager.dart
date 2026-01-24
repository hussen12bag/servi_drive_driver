

abstract class AppConstantManager {
  static const bool stagingEnv = false;
  static const String assetTranslationPath = 'assets/translations';
  static const String appIpConnectionTest = '8.8.8.8';
  // TODO: Verify the correct domain name - current: "servydrive.vercel.app"
  // If DNS lookup fails, check if it should be "servi-drive.vercel.app" or another domain
  static const String baseUrl = "servydrive.vercel.app";
  static String isoCode ="SY";

  static String imageLoader({required String imageAsBase64}) =>
      "/9j/2wBDAP//////////////////////////////////////////////////////////////////////////////////////2wBDAf//////////////////////////////////////////////////////////////////////////////////////$imageAsBase64";
}
