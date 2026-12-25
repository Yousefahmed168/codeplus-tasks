import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/constants/my_icons.dart';
import '../../../core/theme/colors.dart';
import '../../../core/theme/style_atoms.dart';

/// Selectable patient/admin card on the choose-role screen.
class RoleCard extends StatelessWidget {
  const RoleCard({
    super.key,
    required this.selected,
    required this.icon,
    required this.title,
    required this.description,
    required this.onTap,
  });

  final bool selected;
  final IconData icon;
  final String title;
  final String description;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    const selectedColor = AppColors.borderSelected;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeInOut,
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: selected ? selectedColor : AppColors.divider,
          width: selected ? 2 : 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: selected
                ? selectedColor.withValues(alpha: 0.30)
                : AppColors.shadow.withValues(alpha: 0.04),
            blurRadius: selected ? 16.r : 8.r,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: AppColors.transparent,
        borderRadius: BorderRadius.circular(16.r),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16.r),
          child: Padding(
            padding: EdgeInsets.all(16.r),
            child: Row(
              children: [
                // Icon container
                AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  width: 48.r,
                  height: 48.r,
                  decoration: BoxDecoration(
                    color: selected
                        ? selectedColor.withValues(alpha: 0.12)
                        : AppColors.background,
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: Icon(
                    icon,
                    size: 26.r,
                    color: selected ? selectedColor : AppColors.textSecondary,
                  ),
                ),
                16.horizontalSpace,

                // Text
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title, style: context.semiBold16.textPrimary),
                      4.verticalSpace,
                      Text(description, style: context.regular12.textSecondary),
                    ],
                  ),
                ),

                // Checkmark
                AnimatedOpacity(
                  duration: const Duration(milliseconds: 200),
                  opacity: selected ? 1 : 0,
                  child: Container(
                    width: 24.r,
                    height: 24.r,
                    decoration: const BoxDecoration(
                      color: selectedColor,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      MyIcons.checkRounded,
                      size: 16.r,
                      color: AppColors.textOnPrimary,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
