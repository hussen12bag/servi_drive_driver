import 'package:equatable/equatable.dart';

import '../../../../../../core/model/trip_data.dart';
import '../../../../../../core/resource/cubit_status_manager.dart';

class TripDetailsState extends Equatable {
  final String error;
  final CubitStatus status;
  final TripData? trip;
  final String offerError;
  final CubitStatus offerStatus;

  const TripDetailsState({
    required this.error,
    required this.status,
    this.trip,
    required this.offerError,
    required this.offerStatus,
  });

  factory TripDetailsState.initial() {
    return const TripDetailsState(
      error: '',
      status: CubitStatus.initial,
      trip: null,
      offerError: '',
      offerStatus: CubitStatus.initial,
    );
  }

  TripDetailsState copyWith({
    String? error,
    CubitStatus? status,
    TripData? trip,
    String? offerError,
    CubitStatus? offerStatus,
  }) {
    return TripDetailsState(
      error: error ?? this.error,
      status: status ?? this.status,
      trip: trip ?? this.trip,
      offerError: offerError ?? this.offerError,
      offerStatus: offerStatus ?? this.offerStatus,
    );
  }

  @override
  List<Object?> get props => [error, status, trip, offerError, offerStatus];
}
