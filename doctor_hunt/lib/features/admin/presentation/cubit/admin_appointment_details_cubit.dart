import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/di/service_locator.dart';
import '../../../../core/models/appointment_model.dart';
import '../../../../i18n/strings.g.dart';
import '../../../auth/data/repositories/auth_repository.dart';
import '../../../appointments/data/repositories/appointment_repository.dart';

class AdminAppointmentDetailsState {
  final AppointmentModel appointment;
  final bool isLoading;
  final String? errorMessage;
  final String? successAction;

  const AdminAppointmentDetailsState({
    required this.appointment,
    this.isLoading = false,
    this.errorMessage,
    this.successAction,
  });

  AdminAppointmentDetailsState copyWith({
    AppointmentModel? appointment,
    bool? isLoading,
    String? errorMessage,
    String? successAction,
  }) {
    return AdminAppointmentDetailsState(
      appointment: appointment ?? this.appointment,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage,
      successAction: successAction,
    );
  }
}

class AdminAppointmentDetailsCubit
    extends Cubit<AdminAppointmentDetailsState> {
  final AppointmentRepository _appointmentRepository;
  final AuthRepository _authRepository;
  StreamSubscription<AppointmentModel?>? _subscription;

  AdminAppointmentDetailsCubit({
    required AppointmentModel initialAppointment,
    AppointmentRepository? appointmentRepository,
    AuthRepository? authRepository,
  }) : _appointmentRepository =
           appointmentRepository ?? sl<AppointmentRepository>(),
       _authRepository = authRepository ?? sl<AuthRepository>(),
       super(AdminAppointmentDetailsState(appointment: initialAppointment)) {
    _subscribeToAppointment(initialAppointment.id);
  }

  void _subscribeToAppointment(String appointmentId) {
    if (appointmentId.isEmpty) return;
    // Guard: never open a Firestore listener without an authenticated admin.
    if (!_authRepository.isSignedIn) return;
    _subscription?.cancel();
    _subscription = _appointmentRepository
        .watchAppointmentById(appointmentId)
        .listen(
          (updated) {
            if (updated != null) {
              emit(state.copyWith(appointment: updated));
            }
          },
          onError: (err) {
            debugPrint('AdminAppointmentDetailsCubit stream error: $err');
            emit(state.copyWith(errorMessage: t.common.errorGeneric));
          },
        );
  }

  Future<void> cancelAppointment() async {
    emit(state.copyWith(isLoading: true, errorMessage: null));
    try {
      await _appointmentRepository.cancelAppointment(state.appointment.id);
      emit(
        state.copyWith(
          isLoading: false,
          appointment: state.appointment.copyWith(
            status: AppointmentStatus.cancelled,
          ),
          successAction: 'cancelled',
        ),
      );
    } catch (e) {
      debugPrint('AdminAppointmentDetailsCubit: action failed: $e');
      emit(
        state.copyWith(isLoading: false, errorMessage: t.common.errorGeneric),
      );
    }
  }

  Future<void> completeAppointment() async {
    emit(state.copyWith(isLoading: true, errorMessage: null));
    try {
      await _appointmentRepository.completeAppointment(state.appointment.id);
      emit(
        state.copyWith(
          isLoading: false,
          appointment: state.appointment.copyWith(
            status: AppointmentStatus.completed,
          ),
          successAction: 'completed',
        ),
      );
    } catch (e) {
      debugPrint('AdminAppointmentDetailsCubit: action failed: $e');
      emit(
        state.copyWith(isLoading: false, errorMessage: t.common.errorGeneric),
      );
    }
  }

  @override
  Future<void> close() {
    _subscription?.cancel();
    return super.close();
  }
}
