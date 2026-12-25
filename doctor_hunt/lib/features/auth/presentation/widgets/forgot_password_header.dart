import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/my_icons.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/theme/style_atoms.dart';
import '../../../../core/widgets/custom_back_button.dart';
import '../../../../i18n/strings.g.dart';

/// Back button, icon and introduction at the top of forgot-password steps.
class ForgotPasswordHeader extends StatelessWidget {
  const ForgotPasswordHeader({
    super.key,
    required this.onBack,
    required this.subtitle,
    this.title,
    this.icon = MyIcons.lockResetRounded,
  });

  final VoidCallback onBack;
  final String subtitle;
  final String? title;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Align(
          alignment: Alignment.centerLeft,
          child: CustomBackButton(onTap: onBack),
        ),
        24.verticalSpace,
        Center(
          child: Container(
            width: 84.r,
            height: 84.r,
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: AppColors.primary, size: 40.r),
          ),
        ),
        24.verticalSpace,
        Text(
          title ?? t.auth.forgotPassword.title,
          style: context.bold24.textPrimary,
          textAlign: TextAlign.center,
        ),
        12.verticalSpace,
        Text(
          subtitle,
          style: context.regular14.textSecondary,
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
