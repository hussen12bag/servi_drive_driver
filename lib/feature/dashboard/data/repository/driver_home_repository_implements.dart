// import 'package:dartz/dartz.dart';
// import 'package:servi_drive_driver/core/api/api_error/api_failures.dart';
// import 'package:servi_drive_driver/core/api/connector.dart';
// import 'package:servi_drive_driver/core/model/trip_data.dart';

// import '../../domain/entity/request/edit_profile_request_entity.dart';
// import '../../domain/entity/request/make_offer_request_entity.dart';
// import '../../domain/entity/request/upload_profile_image_request_entity.dart';
// import '../../domain/entity/response/my_trips_response_entity.dart';
// import '../../domain/entity/response/profile_response_entity.dart';
// import '../../domain/repository/driver_home_repository.dart';
// import '../datasource/driver_home_remote.dart';

// class DriverHomeRepositoryImplements implements DriverHomeRepository {
//   final DriverHomeRemote remote;

//   DriverHomeRepositoryImplements({required this.remote});

//   @override
//   Future<Either<ApiFailure, MyTripsResponseEntity>> getAvailableTrips({
//     required bool isUrgent,
//     required int page,
//     required int limit,
//     List<int>? status,
//   }) {
//     return Connector<MyTripsResponseEntity>().connect(
//       remote: () async {
//         final result = await remote.getAvailableTrips(
//           isUrgent: isUrgent,
//           page: page,
//           limit: limit,
//           status: status,
//         );
//         return Right(result);
//       },
//     );
//   }

//     @override
//     Future<Either<ApiFailure, ProfileResponseEntity>> getProfile() async {
//       return Connector<ProfileResponseEntity>().connect(
//         remote: () async {
//           final result = await remote.getProfile();
//           return Right(result);
//         },
//       );
//     }

//     @override
//     Future<Either<ApiFailure, bool>> uploadProfileImage({required UploadProfileImageRequestEntity entity}) async {
//       return Connector<bool>().connect(
//         remote: () async {
//           final result = await remote.uploadProfileImage(entity: entity);
//           return Right(result);
//         },
//       );
//     }

//     @override
//     Future<Either<ApiFailure, bool>> editProfile({required EditProfileRequestEntity entity}) async {
//       return Connector<bool>().connect(
//         remote: () async {
//           final result = await remote.editProfile(entity: entity);
//           return Right(result);
//         },
//       );
//     }

//     @override
//     Future<Either<ApiFailure, TripData>> getTripDetails({required String tripId}) async {
//       return Connector<TripData>().connect(
//         remote: () async {
//           final result = await remote.getTripDetails(tripId: tripId);
//           return Right(result);
//         },
//       );
//     }

//     @override
//     Future<Either<ApiFailure, bool>> makeOffer({required MakeOfferRequestEntity entity}) async {
//       return Connector<bool>().connect(
//         remote: () async {
//           final result = await remote.makeOffer(entity: entity);
//           return Right(result);
//         },
//       );
//     }
//   }


