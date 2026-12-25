import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/theme/style_atoms.dart';
import '../../../../core/utils/app_images.dart';
import '../../../../core/widgets/custom_back_button.dart';
import '../../../../i18n/strings.g.dart';

/// Back button, logo, title and subtitle at the top of the admin login form.
class AdminLoginHeader extends StatelessWidget {
  const AdminLoginHeader({super.key, required this.onBack});

  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        3.verticalSpace,
        // Back button
        Align(
          alignment: Alignment.centerLeft,
          child: CustomBackButton(onTap: onBack),
        ),
        24.verticalSpace,
        // Logo
        SvgPicture.asset(AppImages.logo, width: 56.r, height: 56.r),
        12.verticalSpace,
        Text(
          t.admin.login.title,
          style: context.bold24.textPrimary,
          textAlign: TextAlign.center,
        ),
        8.verticalSpace,
        Text(
          t.admin.login.subtitle,
          style: context.regular14.textSecondary,
          textAlign: TextAlign.center,
        ),
        60.verticalSpace,
      ],
    );
  }
}
