import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../../core/api/api_error/api_error.dart';
import '../../../../../../core/model/trip_data.dart';
import '../../../../../../core/resource/cubit_status_manager.dart';
import '../../../domain/usecase/get_trip_details_usecase.dart';
import 'trip_details_state.dart';

class TripDetailsCubit extends Cubit<TripDetailsState> {
  final GetTripDetailsUseCase getTripDetailsUseCase;

  TripDetailsCubit({
    required this.getTripDetailsUseCase,
  }) : super(TripDetailsState.initial());

  void getTripDetails({
    required BuildContext context,
    required String tripId,
  }) async {
    emit(state.copyWith(status: CubitStatus.loading));

    final result = await getTripDetailsUseCase(tripId: tripId);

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
      (trip) {
        emit(state.copyWith(
          status: CubitStatus.success,
          trip: trip,
        ));
      },
    );
  }
}
