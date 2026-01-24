// import 'package:servi_drive_driver/core/api/api_error/api_exception.dart';
// import 'package:servi_drive_driver/core/api/api_error/api_status_code.dart';
// import 'package:servi_drive_driver/core/api/api_links.dart';
// import 'package:servi_drive_driver/core/api/api_methods.dart';
// import 'package:servi_drive_driver/core/model/trip_data.dart';

// import '../../domain/entity/request/edit_profile_request_entity.dart';
// import '../../domain/entity/request/make_offer_request_entity.dart';
// import '../../domain/entity/request/upload_profile_image_request_entity.dart';
// import '../../domain/entity/response/my_trips_response_entity.dart';
// import '../../domain/entity/response/profile_response_entity.dart';

// abstract class DriverHomeRemote {
//   Future<MyTripsResponseEntity> getAvailableTrips({
//     required bool isUrgent,
//     required int page,
//     required int limit,
//     List<int>? status,
//   });
//   Future<ProfileResponseEntity> getProfile();
//   Future<bool> uploadProfileImage({required UploadProfileImageRequestEntity entity});
//   Future<bool> editProfile({required EditProfileRequestEntity entity});
//   Future<TripData> getTripDetails({required String tripId});
//   Future<bool> makeOffer({required MakeOfferRequestEntity entity});
// }

// class DriverHomeRemoteImplement extends DriverHomeRemote {
//   @override
//   Future<MyTripsResponseEntity> getAvailableTrips({
//     required bool isUrgent,
//     required int page,
//     required int limit,
//     List<int>? status,
//   }) async {
//     final String base = ApiGetUrl.availableTrips;

//     final uri = '$base?isUrgent=$isUrgent&page=$page&limit=$limit'
//         '${status != null && status.isNotEmpty ? status.map((s) => '&status=$s').join('') : ''}';

//     final response = await ApiMethods().get(url: uri);

//     if (ApiStatusCode.success().contains(response.statusCode)) {
//       return myTripsResponseEntityFromJson(response.body);
//     } else {
//       throw ApiServerException(response: response);
//     }
//   }


//   @override
//   Future<ProfileResponseEntity> getProfile() async {
//     final response =
//     await ApiMethods().get(url: ApiGetUrl.profile);

//     if (ApiStatusCode.success().contains(response.statusCode)) {
//       return profileResponseEntityFromJson(response.body);
//     } else {
//       throw ApiServerException(response: response);
//     }
//   }

//   @override
//   Future<bool> uploadProfileImage({required UploadProfileImageRequestEntity entity}) async {
//     final response =
//     await ApiMethods().put(url: ApiPutUrl.uploadProfileImage, body: entity.toJson(), query: {});

//     if (ApiStatusCode.success().contains(response.statusCode)) {
//       return true;
//     } else {
//       throw ApiServerException(response: response);
//     }
//   }

//   @override
//   Future<bool> editProfile({required EditProfileRequestEntity entity}) async {
//     final response =
//     await ApiMethods().put(url: ApiPutUrl.editProfile, body: entity.toJson(), query: {});
    
//     if (ApiStatusCode.success().contains(response.statusCode)) {
//       return true;
//     } else {
//       throw ApiServerException(response: response);
//     }
//   }

//   @override
//   Future<TripData> getTripDetails({required String tripId}) async {
//     final response = await ApiMethods().get(url: '${ApiGetUrl.tripDetails}/$tripId');
    
//     if (ApiStatusCode.success().contains(response.statusCode)) {
//       return tripDataFromJson(response.body);
//     } else {
//       throw ApiServerException(response: response);
//     }
//   }

//   @override
//   Future<bool> makeOffer({required MakeOfferRequestEntity entity}) async {
//     final response = await ApiMethods().post(
//       url: ApiPostUrl.makeOffer,
//       body: entity.toJson(),
//     );
    
//     if (ApiStatusCode.success().contains(response.statusCode)) {
//       return true;
//     } else {
//       throw ApiServerException(response: response);
//     }
//   }
// }


