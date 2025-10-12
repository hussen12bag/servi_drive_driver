import 'package:dartz/dartz.dart';
import '../../../../../core/api/api_error/api_failures.dart';
import '../entity/request/upload_profile_image_request_entity.dart';
import '../repository/driver_home_repository.dart';

class UploadProfileImageUsecase {
  final DriverHomeRepository repository;

  UploadProfileImageUsecase({required this.repository});

  Future<Either<ApiFailure, bool>> call({required UploadProfileImageRequestEntity entity}) async {
    return await repository.uploadProfileImage(entity: entity);
  }
} 