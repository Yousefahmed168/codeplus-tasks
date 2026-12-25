import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/models/appointment_model.dart';
import '../../../../core/theme/colors.dart';
import 'appointment_card_actions.dart';
import 'appointment_card_details.dart';
import 'appointment_card_header.dart';

class AdminAppointmentCard extends StatelessWidget {
  final AppointmentModel appointment;
  final VoidCallback? onCancel;
  final VoidCallback? onComplete;
  final VoidCallback? onViewDetails;

  const AdminAppointmentCard({
    super.key,
    required this.appointment,
    this.onCancel,
    this.onComplete,
    this.onViewDetails,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: AppColors.textPrimary.withValues(alpha: 0.05),
            blurRadius: 10.r,
            offset: Offset(0, 3.h),
          ),
        ],
        border: Border.all(
          color: AppColors.divider.withValues(alpha: 0.6),
          width: 1.w,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: onViewDetails,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header (Patient & Doctor)
                AppointmentCardHeader(appointment: appointment),

                Divider(height: 1.h, color: AppColors.divider),

                // Details Row (Date / Time / Fee) + Review Quote
                AppointmentCardDetails(appointment: appointment),
              ],
            ),
          ),

          // Action Buttons
          Padding(
            padding: EdgeInsets.fromLTRB(14.w, 0, 14.w, 14.h),
            child: AppointmentCardActions(
              status: appointment.status,
              onCancel: onCancel,
              onComplete: onComplete,
              onViewDetails: onViewDetails,
            ),
          ),
        ],
      ),
    );
  }
}
