import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/my_icons.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/theme/style_atoms.dart';
import '../../../../i18n/strings.g.dart';

/// Full-width destructive logout action shown at the bottom of settings.
class PatientSettingsLogoutButton extends StatelessWidget {
  const PatientSettingsLogoutButton({
    super.key,
    required this.isBusy,
    required this.onTap,
  });

  final bool isBusy;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: isBusy ? 0.6 : 1,
      child: InkWell(
        onTap: isBusy ? null : onTap,
        borderRadius: BorderRadius.circular(14.r),
        child: Container(
          height: 52.h,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: AppColors.destructiveRedLight,
            borderRadius: BorderRadius.circular(14.r),
            border: Border.all(color: AppColors.error.withValues(alpha: 0.25)),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(MyIcons.logoutRounded, color: AppColors.error, size: 20.r),
              8.horizontalSpace,
              Text(
                t.common.logout,
                style: context.semiBold16.copyWith(color: AppColors.error),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
