import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/my_icons.dart';
import '../../../../core/models/appointment_model.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/theme/style_atoms.dart';
import '../../../../i18n/strings.g.dart';

/// Bottom action row of an admin appointment card, depending on its status.
class AppointmentCardActions extends StatelessWidget {
  const AppointmentCardActions({
    super.key,
    required this.status,
    this.onCancel,
    this.onComplete,
    this.onViewDetails,
  });

  final AppointmentStatus status;
  final VoidCallback? onCancel;
  final VoidCallback? onComplete;
  final VoidCallback? onViewDetails;

  @override
  Widget build(BuildContext context) {
    if (status == AppointmentStatus.upcoming) {
      return Row(
        children: [
          // Cancel Appointment
          Expanded(
            child: OutlinedButton(
              onPressed: onCancel,
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.error,
                side: BorderSide(color: AppColors.error, width: 1.2.w),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10.r),
                ),
                padding: EdgeInsets.symmetric(vertical: 12.h),
              ),
              child: Text(
                t.admin.appointments.cancelAppointment,
                style: context.semiBold12.copyWith(color: AppColors.error),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
          10.horizontalSpace,
          // Mark as Completed
          Expanded(
            child: ElevatedButton(
              onPressed: onComplete,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: AppColors.textOnPrimary,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10.r),
                ),
                padding: EdgeInsets.symmetric(vertical: 12.h),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    MyIcons.checkRounded,
                    size: 16.r,
                    color: AppColors.textOnPrimary,
                  ),
                  4.horizontalSpace,
                  Flexible(
                    child: Text(
                      t.admin.appointments.markCompleted,
                      style: context.semiBold12.copyWith(
                        color: AppColors.textOnPrimary,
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
      );
    }

    // Completed or Cancelled -> View Details button
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton(
        onPressed: onViewDetails,
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.primary,
          side: BorderSide(color: AppColors.primary, width: 1.2.w),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10.r),
          ),
          padding: EdgeInsets.symmetric(vertical: 12.h),
        ),
        child: Text(
          t.admin.appointments.viewDetails,
          style: context.semiBold14.primary,
        ),
      ),
    );
  }
}
