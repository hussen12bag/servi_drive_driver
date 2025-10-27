import 'package:dartz/dartz.dart';
import 'package:servi_drive_driver/core/api/api_error/api_failures.dart';

import '../../../../../core/model/trip_data.dart';
import '../repository/driver_home_repository.dart';

class GetTripDetailsUseCase {
  final DriverHomeRepository repository;

  GetTripDetailsUseCase({required this.repository});

  Future<Either<ApiFailure, TripData>> call({
    required String tripId,
  }) async {
    return await repository.getTripDetails(tripId: tripId);
  }
}
