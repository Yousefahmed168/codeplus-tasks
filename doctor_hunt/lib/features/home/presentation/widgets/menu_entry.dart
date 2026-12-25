import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/my_icons.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/theme/style_atoms.dart';

/// Tappable drawer menu row with leading icon, label and trailing chevron.
class MenuEntry extends StatelessWidget {
  const MenuEntry({
    super.key,
    required this.icon,
    required this.title,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 16.h),
        child: Row(
          children: [
            Icon(icon, color: AppColors.background, size: 24.r),
            16.horizontalSpace,
            Expanded(
              child: Text(
                title,
                style: context.bold16.copyWith(color: AppColors.background),
              ),
            ),
            Icon(
              Directionality.of(context) == TextDirection.rtl
                  ? MyIcons.chevronLeftRounded
                  : MyIcons.chevronRightRounded,
              color: AppColors.background,
              size: 24.r,
            ),
            16.horizontalSpace,
          ],
        ),
      ),
    );
  }
}
