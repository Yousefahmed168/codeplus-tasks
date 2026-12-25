import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/models/appointment_model.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/theme/style_atoms.dart';
import 'appointment_status_pill.dart';

/// Patient avatar, patient name, doctor line and status pill.
class AppointmentCardHeader extends StatelessWidget {
  const AppointmentCardHeader({super.key, required this.appointment});

  final AppointmentModel appointment;

  @override
  Widget build(BuildContext context) {
    final specialty = appointment.doctorSpecialty;
    final doctorLine =
        '${appointment.doctorName}${specialty != null && specialty.isNotEmpty ? ' • $specialty' : ''}';

    return Padding(
      padding: EdgeInsets.all(14.r),
      child: Row(
        children: [
          // Patient Avatar
          ClipRRect(
            borderRadius: BorderRadius.circular(12.r),
            child: Container(
              width: 48.r,
              height: 48.r,
              color: AppColors.primary.withValues(alpha: 0.1),
              child: Center(
                child: Text(
                  appointment.patientName.isNotEmpty
                      ? appointment.patientName[0].toUpperCase()
                      : 'P',
                  style: context.bold18.primary,
                ),
              ),
            ),
          ),
          12.horizontalSpace,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  appointment.patientName,
                  style: context.bold16.textPrimary,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                2.verticalSpace,
                Text(
                  doctorLine,
                  style: context.regular12.textSecondary,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          AppointmentStatusPill(status: appointment.status),
        ],
      ),
    );
  }
}
