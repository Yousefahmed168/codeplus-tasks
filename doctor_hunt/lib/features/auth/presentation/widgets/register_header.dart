import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/routes/app_routes.dart';
import '../../../../core/theme/style_atoms.dart';
import '../../../../core/utils/app_images.dart';
import '../../../../core/widgets/custom_back_button.dart';
import '../../../../i18n/strings.g.dart';
import 'social_button.dart';

/// Back button, title, subtitle and Google button at the top of registration.
class RegisterHeader extends StatelessWidget {
  const RegisterHeader({
    super.key,
    required this.isLoading,
    required this.onGoogleTap,
  });

  final bool isLoading;
  final VoidCallback onGoogleTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Back button
        Align(
          alignment: Alignment.centerLeft,
          child: CustomBackButton(onTap: () => context.go(AppRoutes.role)),
        ),
        10.verticalSpace,
        Text(
          t.auth.register.title,
          style: context.bold24.textPrimary,
          textAlign: TextAlign.center,
        ),
        12.verticalSpace,
        Text(
          t.auth.register.subtitle,
          style: context.medium14.textSecondary,
          textAlign: TextAlign.center,
        ),
        32.verticalSpace,
        Row(
          children: [
            Expanded(
              child: SocialButton(
                label: t.common.google,
                icon: SvgPicture.asset(
                  AppImages.google,
                  width: 20.r,
                  height: 20.r,
                ),
                onTap: isLoading ? () {} : onGoogleTap,
              ),
            ),
          ],
        ),
        30.verticalSpace,
      ],
    );
  }
}
