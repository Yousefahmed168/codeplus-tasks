import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/models/appointment_model.dart';
import '../../../../core/theme/colors.dart';
import 'patient_appointment_actions.dart';
import 'patient_appointment_details.dart';
import 'patient_appointment_header.dart';

class AppointmentCard extends StatelessWidget {
  final AppointmentModel appointment;
  final VoidCallback? onCancel;
  final VoidCallback? onViewDetails;
  final VoidCallback? onRate;

  const AppointmentCard({
    super.key,
    required this.appointment,
    this.onCancel,
    this.onViewDetails,
    this.onRate,
  });

  AppointmentModel get appt => appointment;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: AppColors.textPrimary.withValues(alpha: 0.06),
            blurRadius: 12.r,
            offset: Offset(0, 4.h),
          ),
        ],
      ),
      child: Column(
        children: [
          // Header
          PatientAppointmentHeader(appointment: appointment),

          Divider(height: 1.h, color: AppColors.divider),

          // Details grid
          PatientAppointmentDetails(appointment: appointment),

          // Action buttons
          PatientAppointmentActions(
            appointment: appointment,
            onCancel: onCancel,
            onViewDetails: onViewDetails,
            onRate: onRate,
          ),
        ],
      ),
    );
  }
}
