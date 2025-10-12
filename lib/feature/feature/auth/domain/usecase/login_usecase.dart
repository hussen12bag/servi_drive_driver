import 'package:dartz/dartz.dart';
import 'package:servi_drive_driver/feature/feature/auth/domain/entity/request/login_request_entity.dart';
import 'package:servi_drive_driver/feature/feature/auth/domain/entity/response/login_response_entity.dart';
import '../../../../../core/api/api_error/api_failures.dart';
import '../repository/auth_repository.dart';

class LoginUsecase {
  final AuthRepository repository;

  LoginUsecase({required this.repository});

  Future<Either<ApiFailure, LoginResponseEntity>> call({
    required LoginRequestEntity entity,
  }) async {
    return await repository.login(entity: entity);
  }
}
