import 'package:dartz/dartz.dart';
import 'package:servi_drive_driver/feature/feature/home/domain/repository/driver_home_repository.dart';
import '../../../../../core/api/api_error/api_failures.dart';
import '../entity/request/edit_profile_request_entity.dart';

class EditProfileUsecase {
  final DriverHomeRepository repository;

  EditProfileUsecase({required this.repository});

  Future<Either<ApiFailure, bool>> call({required EditProfileRequestEntity entity}) async {
    return await repository.editProfile(entity: entity);
  }
}