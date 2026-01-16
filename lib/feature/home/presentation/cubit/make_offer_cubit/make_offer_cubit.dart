import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../core/api/api_error/api_error.dart';
import '../../../../../core/resource/cubit_status_manager.dart';
import '../../../domain/entity/request/make_offer_request_entity.dart';
import '../../../domain/usecase/make_offer_usecase.dart';
import 'make_offer_state.dart';

class MakeOfferCubit extends Cubit<MakeOfferState> {
  final MakeOfferUseCase makeOfferUseCase;
//test commit
  MakeOfferCubit({
    required this.makeOfferUseCase,
  }) : super(MakeOfferState.initial());

  void makeOffer({
    required BuildContext context,
    required String tripId,
    required double offerAmount,
    String? description,
  }) async {
    emit(state.copyWith(status: CubitStatus.loading));

    final requestEntity = MakeOfferRequestEntity(
      tripId: tripId,
      proposedPrice: offerAmount,
      description: description,
    );

    final result = await makeOfferUseCase(entity: requestEntity);

    if (isClosed) return;

    result.fold(
      (failure) async {
        final errorEntity = await ApiErrorHandler.mapFailure(
            failure: failure, buildContext: context);
        emit(state.copyWith(
          error: errorEntity.errorMessage,
          status: CubitStatus.error,
        ));
      },
      (success) {
        emit(state.copyWith(
          status: CubitStatus.success,
        ));
      },
    );
  }

  void resetState() {
    emit(MakeOfferState.initial());
  }
}
