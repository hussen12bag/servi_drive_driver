import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:servi_drive_driver/feature/feature/auth/domain/entity/request/login_request_entity.dart';
import 'package:servi_drive_driver/feature/feature/auth/domain/usecase/login_usecase.dart';

import '../../../../../../core/api/api_error/api_error.dart';
import '../../../../../../core/resource/cubit_status_manager.dart';
import '../../../../../../core/storage/shared/shared_pref.dart';
import 'login_state.dart';

/// Eng.Nour Othman ***

class LoginCubit extends Cubit<LoginState> {
  final LoginUsecase usecase;

  LoginCubit({
    required this.usecase,
  }) : super(LoginState.initial());

  void login({
    required BuildContext context,
    required LoginRequestEntity entity,
  }) async {
    emit(state.copyWith(status: CubitStatus.loading));
    final result = await usecase(entity: entity);

    if (isClosed) return;

    result.fold(
      (failure) async {
        final ErrorEntity errorEntity = await ApiErrorHandler.mapFailure(
            failure: failure, buildContext: context);
        ;
        emit(state.copyWith(
          error: errorEntity.errorMessage,
          status: CubitStatus.error,
        ));
      },
      (data) {
        print(data.accessToken);
        print(data.toJson());
        print('-------------');
        AppSharedPreferences.cashToken(token: data.accessToken ??"");
        emit(state.copyWith(
          status: CubitStatus.success,
          entity: data
        ));

      },
    );
  }
}
