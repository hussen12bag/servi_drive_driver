import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../core/api/api_error/api_error.dart';
import '../../../../../core/resource/cubit_status_manager.dart';
import '../../../../../core/resource/enum_manager.dart';
import '../../../domain/usecase/get_available_trips_usecase.dart';
import 'pending_trips_state.dart';

class PendingTripsCubit extends Cubit<PendingTripsState> {
  final GetAvailableTripsUseCase usecase;

  PendingTripsCubit({
    required this.usecase,
  }) : super(PendingTripsState.initial());

  void getPendingTrips({
    required BuildContext context,
    bool isRefresh = false,
    bool isUrgent = false,
    List<int>? status,
    bool? hasAcceptedOffer,
  }) async {
    status = [int.tryParse(EnumManager.pendingTripCode) ?? 1];

    if (isRefresh) {
      emit(state.copyWith(
        status: CubitStatus.loading,
        currentPage: 1,
        trips: [],
        hasReachedMax: false,
      ));
    } else {
      emit(state.copyWith(status: CubitStatus.loading));
    }

    final result = await usecase(
      isUrgent: isUrgent,
      page: state.currentPage,
      limit: 10,
      status: status,
      hasAcceptedOffer: hasAcceptedOffer,
    );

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
      (data) {
        final newTrips = data.data ?? [];
        final updatedTrips =
            isRefresh ? newTrips : [...state.trips, ...newTrips];

        emit(state.copyWith(
          status: CubitStatus.success,
          entity: data,
          trips: updatedTrips,
          hasReachedMax: newTrips.isEmpty,
          currentPage: state.currentPage + 1,
        ));
      },
    );
  }

  void loadMore(
      {required BuildContext context,
      bool isUrgent = false,
      List<int>? status,
      bool? hasAcceptedOffer}) {
    if (!state.hasReachedMax && state.status != CubitStatus.loading) {
      getPendingTrips(
        context: context, 
        isUrgent: isUrgent, 
        status: status,
        hasAcceptedOffer: hasAcceptedOffer,
      );
    }
  }

  void refresh(
      {required BuildContext context,
      bool isUrgent = false,
      List<int>? status,
      bool? hasAcceptedOffer}) {
    getPendingTrips(
      context: context, 
      isRefresh: true, 
      isUrgent: isUrgent, 
      status: status,
      hasAcceptedOffer: hasAcceptedOffer,
    );
  }
}
