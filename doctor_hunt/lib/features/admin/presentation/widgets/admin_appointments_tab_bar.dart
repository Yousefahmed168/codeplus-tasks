import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/colors.dart';
import '../../../../core/theme/style_atoms.dart';
import '../../../../i18n/strings.g.dart';

/// Segmented pill bar used by the admin appointments screen.
class AdminAppointmentsTabBar extends StatelessWidget {
  const AdminAppointmentsTabBar({
    super.key,
    required this.selectedTab,
    required this.onTabSelected,
  });

  final int selectedTab;
  final ValueChanged<int> onTabSelected;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(4.r),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: AppColors.divider.withValues(alpha: 0.5)),
      ),
      child: Row(
        children: [
          _TabItem(
            title: t.admin.appointments.all,
            isSelected: selectedTab == 0,
            onTap: () => onTabSelected(0),
          ),
          _TabItem(
            title: t.admin.appointments.upcoming,
            isSelected: selectedTab == 1,
            onTap: () => onTabSelected(1),
          ),
          _TabItem(
            title: t.admin.appointments.completed,
            isSelected: selectedTab == 2,
            onTap: () => onTabSelected(2),
          ),
          _TabItem(
            title: t.admin.appointments.cancelled,
            isSelected: selectedTab == 3,
            onTap: () => onTabSelected(3),
          ),
        ],
      ),
    );
  }
}

class _TabItem extends StatelessWidget {
  const _TabItem({
    required this.title,
    required this.isSelected,
    required this.onTap,
  });

  final String title;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: EdgeInsets.symmetric(vertical: 10.h),
          decoration: BoxDecoration(
            color: isSelected ? AppColors.primary : AppColors.transparent,
            borderRadius: BorderRadius.circular(8.r),
          ),
          child: Center(
            child: Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: isSelected
                  ? context.semiBold14.copyWith(color: AppColors.textOnPrimary)
                  : context.regular14.textSecondary,
            ),
          ),
        ),
      ),
    );
  }
}
