import 'package:dartz/dartz.dart';
import 'package:servi_drive_driver/core/api/api_error/api_failures.dart';

import '../entity/request/make_offer_request_entity.dart';
import '../repository/driver_home_repository.dart';

class MakeOfferUseCase {
  final DriverHomeRepository repository;

  MakeOfferUseCase({required this.repository});

  Future<Either<ApiFailure, bool>> call({required MakeOfferRequestEntity entity}) async {
    return await repository.makeOffer(entity: entity);
  }
}
