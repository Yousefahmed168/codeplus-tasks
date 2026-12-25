import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/my_icons.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/theme/style_atoms.dart';
import '../../../../core/widgets/main_button.dart';
import '../../../../i18n/strings.g.dart';
import 'forgot_password_error_box.dart';
import 'forgot_password_text_button.dart';

/// Confirmation view shown after the reset-link request succeeds.
class ForgotPasswordSentView extends StatelessWidget {
  const ForgotPasswordSentView({
    super.key,
    required this.email,
    required this.resendSecondsRemaining,
    required this.isResending,
    required this.onResend,
    required this.onBackToLogin,
    this.errorMessage,
  });

  final String email;
  final int resendSecondsRemaining;
  final bool isResending;
  final VoidCallback onResend;
  final VoidCallback onBackToLogin;
  final String? errorMessage;

  @override
  Widget build(BuildContext context) {
    final canResend = !isResending && resendSecondsRemaining == 0;
    final String resendLabel;
    if (isResending) {
      resendLabel = t.auth.forgotPassword.resendSending;
    } else if (resendSecondsRemaining > 0) {
      resendLabel = t.auth.forgotPassword.resendIn(
        seconds: resendSecondsRemaining,
      );
    } else {
      resendLabel = t.auth.forgotPassword.resend;
    }

    return SafeArea(
      child: SingleChildScrollView(
        padding: EdgeInsets.all(24.r),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            32.verticalSpace,
            Center(
              child: Container(
                width: 96.r,
                height: 96.r,
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  MyIcons.markEmailReadRounded,
                  color: AppColors.primary,
                  size: 46.r,
                ),
              ),
            ),
            24.verticalSpace,
            Text(
              t.auth.forgotPassword.sentTitle,
              style: context.bold24.textPrimary,
              textAlign: TextAlign.center,
            ),
            12.verticalSpace,
            Text(
              t.auth.forgotPassword.sentSubtitle(email: email),
              style: context.regular14.textSecondary,
              textAlign: TextAlign.center,
            ),
            16.verticalSpace,
            Text(
              t.auth.forgotPassword.checkSpam,
              style: context.regular12.textSecondary,
              textAlign: TextAlign.center,
            ),
            if (errorMessage != null) ...[
              16.verticalSpace,
              ForgotPasswordErrorBox(message: errorMessage!),
            ],
            32.verticalSpace,
            MainButton(
              text: resendLabel,
              bgColor: AppColors.primary,
              textColor: AppColors.surface,
              disabledBgColor: AppColors.textSecondary,
              disabledTextColor: AppColors.surface,
              onPressed: canResend ? onResend : null,
            ),
            12.verticalSpace,
            ForgotPasswordTextButton(
              label: t.auth.forgotPassword.backToLogin,
              onPressed: onBackToLogin,
              isEnabled: canResend == false,
            ),
          ],
        ),
      ),
    );
  }
}
