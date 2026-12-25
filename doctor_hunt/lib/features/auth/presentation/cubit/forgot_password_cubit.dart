import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/di/service_locator.dart';
import '../../data/repositories/auth_repository.dart';
import 'forgot_password_state.dart';

/// Drives the reset-link password recovery flow.
class ForgotPasswordCubit extends Cubit<ForgotPasswordState> {
  ForgotPasswordCubit({
    AuthRepository? repository,
    int? resendCooldownSeconds,
  }) : this._(repository ?? sl<AuthRepository>(), resendCooldownSeconds);

  ForgotPasswordCubit._(AuthRepository repository, int? cooldown)
    : _repository = repository,
      _resendCooldownOverride = cooldown,
      super(const ForgotPasswordState());

  static const int _defaultResendCooldownSeconds = 60;

  final AuthRepository _repository;
  final int? _resendCooldownOverride;

  Timer? _cooldownTimer;
  int _remainingSeconds = 0;
  int _generation = 0;

  /// Sends the Firebase password-reset link to [email].
  Future<void> send(String email) async {
    final current = state;
    if (current.isSending || current.isResending) return;
    if (current.isSent && !current.canResend) return;

    final trimmed = email.trim();
    final generation = ++_generation;
    _cancelCooldown();
    emit(
      current.copyWith(
        status: ForgotPasswordStatus.sending,
        email: trimmed,
        isResending: false,
        resendSecondsRemaining: 0,
        errorMessage: null,
      ),
    );

    try {
      await _repository.sendPasswordResetEmail(trimmed);
      if (isClosed || generation != _generation) return;
      _startCooldown(
        trimmed,
        generation,
        seconds: _resendCooldownOverride ?? _defaultResendCooldownSeconds,
      );
    } catch (e) {
      debugPrint('ForgotPasswordCubit: reset link send failed: $e');
      if (isClosed || generation != _generation) return;
      emit(
        state.copyWith(
          status: ForgotPasswordStatus.error,
          isResending: false,
          resendSecondsRemaining: 0,
          errorMessage: _repository.messageForError(e),
        ),
      );
    }
  }

  /// Resends the reset link once the cooldown has elapsed.
  Future<void> resend() async {
    final current = state;
    if (!current.isSent ||
        current.isSending ||
        current.isResending ||
        !current.canResend) {
      return;
    }

    final email = current.email;
    final generation = ++_generation;
    _cancelCooldown();
    emit(
      current.copyWith(
        isResending: true,
        resendSecondsRemaining: 0,
        errorMessage: null,
      ),
    );

    try {
      await _repository.sendPasswordResetEmail(email);
      if (isClosed || generation != _generation) return;
      _startCooldown(
        email,
        generation,
        seconds: _resendCooldownOverride ?? _defaultResendCooldownSeconds,
      );
    } catch (e) {
      debugPrint('ForgotPasswordCubit: reset link resend failed: $e');
      if (isClosed || generation != _generation) return;
      emit(
        state.copyWith(
          isResending: false,
          resendSecondsRemaining: 0,
          errorMessage: _repository.messageForError(e),
        ),
      );
    }
  }

  void _startCooldown(String email, int generation, {required int seconds}) {
    _cancelCooldown();
    _remainingSeconds = seconds < 0 ? 0 : seconds;
    emit(
      state.copyWith(
        status: ForgotPasswordStatus.sent,
        email: email,
        isResending: false,
        resendSecondsRemaining: _remainingSeconds,
        errorMessage: null,
      ),
    );
    if (_remainingSeconds == 0) return;

    _cooldownTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (isClosed || generation != _generation) {
        timer.cancel();
        return;
      }
      if (_remainingSeconds > 0) _remainingSeconds--;
      if (_remainingSeconds == 0) {
        timer.cancel();
        _cooldownTimer = null;
      }
      emit(state.copyWith(resendSecondsRemaining: _remainingSeconds));
    });
  }

  void _cancelCooldown() {
    _cooldownTimer?.cancel();
    _cooldownTimer = null;
    _remainingSeconds = 0;
  }

  @override
  Future<void> close() {
    _cancelCooldown();
    return super.close();
  }
}
