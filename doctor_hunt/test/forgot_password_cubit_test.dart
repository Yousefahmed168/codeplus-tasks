import 'package:doctor_hunt/features/auth/presentation/cubit/forgot_password_cubit.dart';
import 'package:doctor_hunt/features/auth/presentation/cubit/forgot_password_state.dart';
import 'package:flutter_test/flutter_test.dart';

import 'fakes/fake_services.dart';

void main() {
  late FakeAuthRepository repo;

  setUp(() {
    repo = FakeAuthRepository();
  });

  ForgotPasswordCubit buildCubit({int cooldown = 0}) {
    final cubit = ForgotPasswordCubit(
      repository: repo,
      resendCooldownSeconds: cooldown,
    );
    addTearDown(cubit.close);
    return cubit;
  }

  test('initial state starts on the email step', () {
    final cubit = buildCubit();

    expect(cubit.state.status, ForgotPasswordStatus.initial);
    expect(cubit.state.email, isEmpty);
    expect(cubit.state.isSending, isFalse);
    expect(cubit.state.isSent, isFalse);
    expect(cubit.state.errorMessage, isNull);
  });

  test('send trims the email, sends the link and enters the sent state', () async {
    final cubit = buildCubit(cooldown: 60);

    await cubit.send('  patient@test.com  ');

    expect(repo.resetEmails, ['patient@test.com']);
    expect(cubit.state.status, ForgotPasswordStatus.sent);
    expect(cubit.state.email, 'patient@test.com');
    expect(cubit.state.resendSecondsRemaining, 60);
    expect(cubit.state.canResend, isFalse);
    expect(cubit.state.isSending, isFalse);
    expect(cubit.state.errorMessage, isNull);
  });

  test('resend is ignored while the cooldown is active', () async {
    final cubit = buildCubit(cooldown: 60);

    await cubit.send('patient@test.com');
    await cubit.resend();
    await cubit.send('patient@test.com');

    expect(repo.resetEmails.length, 1);
    expect(cubit.state.status, ForgotPasswordStatus.sent);
  });

  test('resend works after the cooldown override of zero', () async {
    final cubit = buildCubit();

    await cubit.send('patient@test.com');
    expect(cubit.state.canResend, isTrue);
    expect(cubit.state.resendSecondsRemaining, 0);

    await cubit.resend();

    expect(repo.resetEmails, ['patient@test.com', 'patient@test.com']);
    expect(cubit.state.status, ForgotPasswordStatus.sent);
    expect(cubit.state.isResending, isFalse);
  });

  test('cooldown ticks down and unlocks resend', () async {
    final cubit = buildCubit(cooldown: 1);

    await cubit.send('patient@test.com');
    expect(cubit.state.resendSecondsRemaining, 1);

    await Future<void>.delayed(const Duration(milliseconds: 1100));

    expect(cubit.state.resendSecondsRemaining, 0);
    expect(cubit.state.canResend, isTrue);

    await cubit.resend();
    expect(repo.resetEmails.length, 2);
  });

  test('send failure shows an error and clears the loading state', () async {
    repo.resetPasswordError = Exception('link-failed');
    final cubit = buildCubit();

    await cubit.send('patient@test.com');

    expect(cubit.state.status, ForgotPasswordStatus.error);
    expect(cubit.state.email, 'patient@test.com');
    expect(cubit.state.errorMessage, 'Exception: link-failed');
    expect(cubit.state.isSending, isFalse);
    expect(cubit.state.resendSecondsRemaining, 0);
    expect(repo.resetEmails, isEmpty);
  });

  test('resend failure stays on the sent view and shows the error', () async {
    final cubit = buildCubit();

    await cubit.send('patient@test.com');
    repo.resetPasswordError = Exception('resend-failed');
    await cubit.resend();

    expect(cubit.state.status, ForgotPasswordStatus.sent);
    expect(cubit.state.errorMessage, 'Exception: resend-failed');
    expect(cubit.state.isResending, isFalse);
    expect(cubit.state.canResend, isTrue);
    expect(repo.resetEmails.length, 1);
  });

  test('resend is ignored before a link has been sent', () async {
    final cubit = buildCubit();

    await cubit.resend();

    expect(repo.resetEmails, isEmpty);
    expect(cubit.state.status, ForgotPasswordStatus.initial);
  });

  test('closing the cubit cancels the cooldown timer', () async {
    final cubit = ForgotPasswordCubit(
      repository: repo,
      resendCooldownSeconds: 60,
    );

    await cubit.send('patient@test.com');
    expect(cubit.state.resendSecondsRemaining, 60);

    await cubit.close();
  });
}
