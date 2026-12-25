import 'dart:async';

import 'package:doctor_hunt/features/auth/presentation/cubit/forgot_password_cubit.dart';
import 'package:doctor_hunt/features/auth/presentation/pages/forgot_password_screen.dart';
import 'package:doctor_hunt/i18n/strings.g.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';

import 'fakes/fake_services.dart';

class _DelayedAuthRepository extends FakeAuthRepository {
  Completer<void>? pending;

  @override
  Future<void> sendPasswordResetEmail(String email) async {
    resetEmails.add(email);
    final completer = pending;
    if (completer != null) await completer.future;
  }
}

void main() {
  setUpAll(() => LocaleSettings.setLocaleSync(AppLocale.en));

  Future<void> pumpScreen(
    WidgetTester tester,
    ForgotPasswordCubit cubit, {
    String? initialEmail,
  }) async {
    await tester.binding.setSurfaceSize(const Size(430, 932));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(375, 812),
        builder: (_, _) => MaterialApp(
          home: BlocProvider.value(
            value: cubit,
            child: ForgotPasswordScreen(initialEmail: initialEmail),
          ),
        ),
      ),
    );
  }

  testWidgets('validates the email, sends the link and shows the sent view', (
    tester,
  ) async {
    final repo = FakeAuthRepository();
    final cubit = ForgotPasswordCubit(
      repository: repo,
      resendCooldownSeconds: 0,
    );
    addTearDown(cubit.close);

    await pumpScreen(tester, cubit);

    await tester.tap(
      find.widgetWithText(ElevatedButton, t.auth.forgotPassword.send),
    );
    await tester.pump();
    expect(find.text(t.common.validation.enterEmail), findsOneWidget);

    await tester.enterText(find.byType(TextFormField), 'not-an-email');
    await tester.tap(
      find.widgetWithText(ElevatedButton, t.auth.forgotPassword.send),
    );
    await tester.pump();
    expect(find.text(t.common.validation.validEmail), findsOneWidget);
    expect(repo.resetEmails, isEmpty);

    await tester.enterText(find.byType(TextFormField), '  patient@test.com  ');
    await tester.tap(
      find.widgetWithText(ElevatedButton, t.auth.forgotPassword.send),
    );
    await tester.pumpAndSettle();

    expect(repo.resetEmails, ['patient@test.com']);
    expect(find.text(t.auth.forgotPassword.sentTitle), findsOneWidget);
    expect(
      find.text(
        t.auth.forgotPassword.sentSubtitle(email: 'patient@test.com'),
      ),
      findsOneWidget,
    );

    await tester.tap(
      find.widgetWithText(ElevatedButton, t.auth.forgotPassword.resend),
    );
    await tester.pumpAndSettle();

    expect(repo.resetEmails.length, 2);
  });

  testWidgets('disables the submit button and guards against double taps', (
    tester,
  ) async {
    final repo = _DelayedAuthRepository()..pending = Completer<void>();
    final cubit = ForgotPasswordCubit(
      repository: repo,
      resendCooldownSeconds: 0,
    );
    addTearDown(cubit.close);

    await pumpScreen(tester, cubit);
    await tester.enterText(find.byType(TextFormField), 'patient@test.com');

    await tester.tap(
      find.widgetWithText(ElevatedButton, t.auth.forgotPassword.send),
    );
    await tester.pump();

    expect(find.text(t.auth.forgotPassword.sending), findsOneWidget);
    final button = tester.widget<ElevatedButton>(
      find.widgetWithText(ElevatedButton, t.auth.forgotPassword.sending),
    );
    expect(button.onPressed, isNull);

    await tester.tap(find.byType(ElevatedButton));
    await tester.pump();
    expect(repo.resetEmails.length, 1);

    repo.pending!.complete();
    await tester.pumpAndSettle();

    expect(find.text(t.auth.forgotPassword.sentTitle), findsOneWidget);
  });

  testWidgets('shows the error and stays on the form when sending fails', (
    tester,
  ) async {
    final repo = FakeAuthRepository()
      ..resetPasswordError = Exception('link-failed');
    final cubit = ForgotPasswordCubit(
      repository: repo,
      resendCooldownSeconds: 0,
    );
    addTearDown(cubit.close);

    await pumpScreen(tester, cubit);
    await tester.enterText(find.byType(TextFormField), 'patient@test.com');
    await tester.tap(
      find.widgetWithText(ElevatedButton, t.auth.forgotPassword.send),
    );
    await tester.pumpAndSettle();

    expect(find.text('Exception: link-failed'), findsOneWidget);
    expect(find.text(t.auth.forgotPassword.sentTitle), findsNothing);
    expect(
      find.widgetWithText(ElevatedButton, t.auth.forgotPassword.send),
      findsOneWidget,
    );
  });

  testWidgets('shows resend errors on the sent view and allows retrying', (
    tester,
  ) async {
    final repo = FakeAuthRepository();
    final cubit = ForgotPasswordCubit(
      repository: repo,
      resendCooldownSeconds: 0,
    );
    addTearDown(cubit.close);

    await pumpScreen(tester, cubit);
    await tester.enterText(find.byType(TextFormField), 'patient@test.com');
    await tester.tap(
      find.widgetWithText(ElevatedButton, t.auth.forgotPassword.send),
    );
    await tester.pumpAndSettle();

    repo.resetPasswordError = Exception('resend-failed');
    await tester.tap(
      find.widgetWithText(ElevatedButton, t.auth.forgotPassword.resend),
    );
    await tester.pumpAndSettle();

    expect(find.text(t.auth.forgotPassword.sentTitle), findsOneWidget);
    expect(find.text('Exception: resend-failed'), findsOneWidget);
    expect(
      find.widgetWithText(ElevatedButton, t.auth.forgotPassword.resend),
      findsOneWidget,
    );
  });

  testWidgets('prefills the email passed from the login screen', (
    tester,
  ) async {
    final repo = FakeAuthRepository();
    final cubit = ForgotPasswordCubit(repository: repo);
    addTearDown(cubit.close);

    await pumpScreen(tester, cubit, initialEmail: 'saved@test.com');

    expect(find.text('saved@test.com'), findsOneWidget);
  });
}
