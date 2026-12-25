import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/my_icons.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/theme/style_atoms.dart';

/// Inline error banner shared by the forgot-password views.
class ForgotPasswordErrorBox extends StatelessWidget {
  const ForgotPasswordErrorBox({super.key, required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(12.r),
      decoration: BoxDecoration(
        color: AppColors.destructiveRedLight,
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(color: AppColors.error.withValues(alpha: 0.2)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(MyIcons.errorOutlineRounded, color: AppColors.error, size: 18.r),
          8.horizontalSpace,
          Expanded(
            child: Text(message, style: context.regular12.error),
          ),
        ],
      ),
    );
  }
}
