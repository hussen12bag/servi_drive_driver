import 'package:dartz/dartz.dart';
import 'package:servi_drive_driver/core/api/api_error/api_failures.dart';

import '../entity/my_trips_response_entity.dart';

abstract class DriverHomeRepository {
  Future<Either<ApiFailure, MyTripsResponseEntity>> getAvailableTrips({
    required bool isUrgent,
    required int page,
    required int limit,
    List<int>? status,
  });
}


