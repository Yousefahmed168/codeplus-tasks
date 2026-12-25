import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/models/appointment_model.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/theme/style_atoms.dart';
import '../../../../i18n/strings.g.dart';

/// Action row of a patient appointment card, depending on its status.
class PatientAppointmentActions extends StatelessWidget {
  const PatientAppointmentActions({
    super.key,
    required this.appointment,
    this.onCancel,
    this.onViewDetails,
    this.onRate,
  });

  final AppointmentModel appointment;
  final VoidCallback? onCancel;
  final VoidCallback? onViewDetails;
  final VoidCallback? onRate;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(14.r),
      child: Row(
        children: [
          if (appointment.status == AppointmentStatus.upcoming) ...[
            Expanded(
              child: _OutlinedBtn(
                label: t.appointments.viewDetails,
                onTap: onViewDetails,
              ),
            ),
            10.horizontalSpace,
            Expanded(
              child: _OutlinedBtn(
                label: t.appointments.cancelAppointment,
                color: AppColors.error,
                onTap: onCancel,
              ),
            ),
          ] else if (appointment.status == AppointmentStatus.completed) ...[
            Expanded(
              child: _OutlinedBtn(
                label: t.appointments.viewDetails,
                onTap: onViewDetails,
              ),
            ),
            if (!appointment.hasReviewed) ...[
              10.horizontalSpace,
              Expanded(
                child: _FilledBtn(
                  label: t.appointments.rateDoctor,
                  onTap: onRate,
                ),
              ),
            ],
          ] else ...[
            Expanded(
              child: _OutlinedBtn(
                label: t.appointments.viewDetails,
                onTap: onViewDetails,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _OutlinedBtn extends StatelessWidget {
  const _OutlinedBtn({
    required this.label,
    this.onTap,
    this.color = AppColors.primary,
  });

  final String label;
  final VoidCallback? onTap;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 11.h),
        decoration: BoxDecoration(
          border: Border.all(color: color),
          borderRadius: BorderRadius.circular(10.r),
        ),
        child: Text(
          label,
          textAlign: TextAlign.center,
          style: context.semiBold14.copyWith(color: color),
        ),
      ),
    );
  }
}

class _FilledBtn extends StatelessWidget {
  const _FilledBtn({required this.label, this.onTap});

  final String label;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 11.h),
        decoration: BoxDecoration(
          gradient: onTap != null ? AppColors.primaryGradient : null,
          color: onTap == null ? AppColors.textHint : null,
          borderRadius: BorderRadius.circular(10.r),
        ),
        child: Text(
          label,
          textAlign: TextAlign.center,
          style: context.semiBold14.textOnPrimary,
        ),
      ),
    );
  }
}
