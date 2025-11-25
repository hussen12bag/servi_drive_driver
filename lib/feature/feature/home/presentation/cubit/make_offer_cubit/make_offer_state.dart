import 'package:servi_drive_driver/core/resource/cubit_status_manager.dart';

class MakeOfferState {
  final CubitStatus status;
  final String? error;

  const MakeOfferState({
    this.status = CubitStatus.initial,
    this.error,
  });

  MakeOfferState copyWith({
    CubitStatus? status,
    String? error,
  }) {
    return MakeOfferState(
      status: status ?? this.status,
      error: error ?? this.error,
    );
  }

  factory MakeOfferState.initial() {
    return const MakeOfferState();
  }
}
