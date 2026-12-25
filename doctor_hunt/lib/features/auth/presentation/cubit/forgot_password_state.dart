import 'package:equatable/equatable.dart';

/// Lifecycle of the reset-link request.
enum ForgotPasswordStatus { initial, sending, sent, error }

/// Immutable state for the forgot-password flow.
class ForgotPasswordState extends Equatable {
  final ForgotPasswordStatus status;
  final String email;
  final int resendSecondsRemaining;
  final bool isResending;
  final String? errorMessage;

  const ForgotPasswordState({
    this.status = ForgotPasswordStatus.initial,
    this.email = '',
    this.resendSecondsRemaining = 0,
    this.isResending = false,
    this.errorMessage,
  });

  bool get isSending => status == ForgotPasswordStatus.sending;

  bool get isSent => status == ForgotPasswordStatus.sent;

  bool get canResend =>
      !isSending && !isResending && resendSecondsRemaining == 0;

  static const Object _unset = Object();

  ForgotPasswordState copyWith({
    ForgotPasswordStatus? status,
    String? email,
    int? resendSecondsRemaining,
    bool? isResending,
    Object? errorMessage = _unset,
  }) {
    return ForgotPasswordState(
      status: status ?? this.status,
      email: email ?? this.email,
      resendSecondsRemaining:
          resendSecondsRemaining ?? this.resendSecondsRemaining,
      isResending: isResending ?? this.isResending,
      errorMessage: identical(errorMessage, _unset)
          ? this.errorMessage
          : errorMessage as String?,
    );
  }

  @override
  List<Object?> get props => [
    status,
    email,
    resendSecondsRemaining,
    isResending,
    errorMessage,
  ];
}
