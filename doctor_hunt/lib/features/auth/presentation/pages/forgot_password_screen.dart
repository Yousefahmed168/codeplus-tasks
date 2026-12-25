import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/routes/app_routes.dart';
import '../../../../core/widgets/app_background.dart';
import '../cubit/forgot_password_cubit.dart';
import '../cubit/forgot_password_state.dart';
import '../widgets/forgot_password_form.dart';
import '../widgets/forgot_password_sent_view.dart';

class ForgotPasswordScreen extends StatelessWidget {
  const ForgotPasswordScreen({super.key, this.initialEmail});

  final String? initialEmail;

  void _backToLogin(BuildContext context) {
    if (context.canPop()) {
      context.pop();
    } else {
      context.go(AppRoutes.login);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AppBackground(
      child: BlocBuilder<ForgotPasswordCubit, ForgotPasswordState>(
        builder: (context, state) {
          final cubit = context.read<ForgotPasswordCubit>();

          if (state.isSent) {
            return ForgotPasswordSentView(
              email: state.email,
              resendSecondsRemaining: state.resendSecondsRemaining,
              isResending: state.isResending,
              errorMessage: state.errorMessage,
              onResend: cubit.resend,
              onBackToLogin: () => _backToLogin(context),
            );
          }

          return ForgotPasswordForm(
            initialEmail: state.email.isNotEmpty
                ? state.email
                : (initialEmail?.trim() ?? ''),
            isLoading: state.isSending,
            errorMessage: state.errorMessage,
            onSubmit: cubit.send,
            onBack: () => _backToLogin(context),
          );
        },
      ),
    );
  }
}
