import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/my_icons.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/theme/style_atoms.dart';
import '../../../../i18n/strings.g.dart';

/// Active/inactive switch card shown in the edit doctor form.
class DoctorFormStatusCard extends StatelessWidget {
  const DoctorFormStatusCard({
    super.key,
    required this.isActive,
    required this.onStatusChanged,
  });

  final bool isActive;
  final ValueChanged<bool> onStatusChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(8.r),
            decoration: BoxDecoration(
              color: isActive
                  ? AppColors.success.withValues(alpha: 0.1)
                  : AppColors.error.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(
              isActive ? MyIcons.checkCircleOutline : MyIcons.cancelOutlined,
              color: isActive ? AppColors.success : AppColors.error,
              size: 20.r,
            ),
          ),
          12.horizontalSpace,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  t.admin.createDoctor.statusLabel,
                  style: context.semiBold14.textPrimary,
                ),
                Text(
                  isActive
                      ? t.admin.createDoctor.statusSubtitle
                      : t.admin.doctorDetails.inactive,
                  style: context.regular12.textSecondary,
                ),
              ],
            ),
          ),
          Switch(
            value: isActive,
            onChanged: onStatusChanged,
            activeThumbColor: AppColors.primary,
          ),
        ],
      ),
    );
  }
}
