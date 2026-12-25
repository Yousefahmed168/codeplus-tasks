import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/my_icons.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/theme/style_atoms.dart';
import '../../../../i18n/strings.g.dart';

/// Cancel / mark-completed bar shown for upcoming admin appointments.
class AppointmentActionsBar extends StatelessWidget {
  const AppointmentActionsBar({
    super.key,
    required this.isLoading,
    required this.onCancel,
    required this.onComplete,
  });

  final bool isLoading;
  final VoidCallback onCancel;
  final VoidCallback onComplete;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(20.w, 12.h, 20.w, 24.h),
      decoration: BoxDecoration(
        color: AppColors.surface,
        boxShadow: [
          BoxShadow(
            color: AppColors.textPrimary.withValues(alpha: 0.04),
            blurRadius: 10,
            offset: const Offset(0, -3),
          ),
        ],
      ),
      child: SafeArea(
        child: Row(
          children: [
            Expanded(
              child: OutlinedButton(
                onPressed: isLoading ? null : onCancel,
                style: OutlinedButton.styleFrom(
                  backgroundColor: AppColors.destructiveRedLight,
                  foregroundColor: AppColors.destructiveRed,
                  side: const BorderSide(
                    color: AppColors.destructiveRed,
                    width: 1.2,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14.r),
                  ),
                  padding: EdgeInsets.symmetric(vertical: 14.h),
                ),
                child: Text(
                  t.admin.appointments.cancelAppointment,
                  style: context.semiBold14.copyWith(
                    color: AppColors.destructiveRed,
                  ),
                ),
              ),
            ),
            12.w.horizontalSpace,
            Expanded(
              child: ElevatedButton(
                onPressed: isLoading ? null : onComplete,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.emeraldGreen,
                  foregroundColor: AppColors.surface,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14.r),
                  ),
                  padding: EdgeInsets.symmetric(vertical: 14.h),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      MyIcons.check,
                      size: 18,
                      color: AppColors.surface,
                    ),
                    6.w.horizontalSpace,
                    Flexible(
                      child: Text(
                        t.admin.appointments.markCompleted,
                        style: context.semiBold14.copyWith(
                          color: AppColors.surface,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
