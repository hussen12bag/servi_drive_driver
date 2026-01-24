// import 'package:dartz/dartz.dart';
// import 'package:servi_drive_driver/core/api/api_error/api_failures.dart';
// import 'package:servi_drive_driver/core/model/trip_data.dart';

// import '../entity/request/edit_profile_request_entity.dart';
// import '../entity/request/make_offer_request_entity.dart';
// import '../entity/request/upload_profile_image_request_entity.dart';
// import '../entity/response/my_trips_response_entity.dart';
// import '../entity/response/profile_response_entity.dart';

// abstract class DriverHomeRepository {
//   Future<Either<ApiFailure, MyTripsResponseEntity>> getAvailableTrips({
//     required bool isUrgent,
//     required int page,
//     required int limit,
//     List<int>? status,
//   });

//   Future<Either<ApiFailure, ProfileResponseEntity>> getProfile();
//   Future<Either<ApiFailure, bool>> uploadProfileImage({required UploadProfileImageRequestEntity entity});
//   Future<Either<ApiFailure, bool>> editProfile({required EditProfileRequestEntity entity});
//   Future<Either<ApiFailure, TripData>> getTripDetails({required String tripId});
//   Future<Either<ApiFailure, bool>> makeOffer({required MakeOfferRequestEntity entity});
// }


