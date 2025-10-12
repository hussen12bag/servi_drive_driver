

import 'dart:convert';

import 'package:servi_drive_driver/feature/feature/auth/domain/entity/response/login_response_entity.dart';
import '../../../../../../core/api/api_error/api_exception.dart';
import '../../../../../../core/api/api_error/api_status_code.dart';
import '../../../../../../core/api/api_links.dart';
import '../../../../../../core/api/api_methods.dart';
import '../../../domain/entity/request/login_request_entity.dart';

///
/// created by eng nour othman ***
/// at 23/2/2025
///

abstract class AuthRemote {
  Future<LoginResponseEntity> login({required LoginRequestEntity entity});
}

class AuthRemoteImplement extends AuthRemote {
  @override
  Future<LoginResponseEntity> login({required LoginRequestEntity entity}) async{
    final response =
    await ApiMethods().post(url: ApiPostUrl.login,body: entity.toJson());
    print(response.body);
    print('------------------------');
    if (ApiStatusCode.success().contains(response.statusCode)) {
      return loginResponseEntityFromJson(response.body);
    }

    if( jsonDecode(response.body)['errorCode'] == "PHONE_NOT_VERIFIED"){
      return loginResponseEntityFromJson('{"isVerified": false}');

    }
    else {
      throw ApiServerException(response: response);
    }
  }
}
