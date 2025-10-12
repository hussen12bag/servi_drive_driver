import 'package:dartz/dartz.dart';
import 'package:servi_drive_driver/feature/feature/auth/domain/entity/request/login_request_entity.dart';
import 'package:servi_drive_driver/feature/feature/auth/domain/entity/response/login_response_entity.dart';
import '../../../../../core/api/api_error/api_failures.dart';

///
/// created by eng nour othman ***
/// at 23/2/2025
///
abstract class AuthRepository {
  Future<Either<ApiFailure, LoginResponseEntity>> login({
    required LoginRequestEntity entity,
  });
}
