class ApiGetUrl {

  static String tripRoutes = "trip-routes/active";
  static String conditions = "preferred-conditions/active";
  static String profile = "driver-profile/my-profile";
  static String myTrips = "trip-requests/my-trips";
  static String tripDetails = "trip-requests";
  static String editTrip = "trip-requests";
  static String tripOffers = "offers/trip";
  static String availableTrips = "trip-requests/available";


}

class ApiPostUrl {
  static String register = "auth/register";
  static String createTrip = "trip-requests";
  static String login = "auth/login";
  static String verifyOtp = "auth/verify-otp";
  static String resendOtp = "auth/resend-otp";
  static String forgotPassword = "auth/forgot-password";
  static String resetPassword = "auth/reset-password";
  static String makeOffer = "offers";
    static String editProfile = "driver-profile";


}


class ApiDeleteUrl {

  static String deleteAccount = "functions/deleteAccount";


}
class ApiPutUrl {
  static String uploadProfileImage = "user/image";

}
