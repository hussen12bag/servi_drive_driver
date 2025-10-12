import 'package:dartz/dartz.dart';
import '../../../../../core/api/api_error/api_failures.dart';
import '../entity/response/profile_response_entity.dart';
import '../repository/driver_home_repository.dart';

class GetProfileUsecase {
  final DriverHomeRepository repository;

  GetProfileUsecase({required this.repository});

  Future<Either<ApiFailure, ProfileResponseEntity>> call() async {
    return await repository.getProfile();
  }
} 