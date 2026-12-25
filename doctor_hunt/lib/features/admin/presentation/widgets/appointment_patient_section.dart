import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/my_icons.dart';
import '../../../../core/models/appointment_model.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/theme/style_atoms.dart';
import '../../../../i18n/strings.g.dart';
import 'appointment_info_card.dart';
import 'appointment_photo_avatar.dart';

/// Patient block of the admin appointment details screen.
class AppointmentPatientSection extends StatelessWidget {
  const AppointmentPatientSection({super.key, required this.appointment});

  final AppointmentModel appointment;

  @override
  Widget build(BuildContext context) {
    final phone = appointment.patientPhone?.trim() ?? '';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(t.admin.appointments.patient, style: context.bold16.textPrimary),
        8.h.verticalSpace,
        AppointmentInfoCard(
          child: Row(
            children: [
              AppointmentPhotoAvatar(name: appointment.patientName),
              14.w.horizontalSpace,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      appointment.patientName,
                      style: context.bold16.textPrimary,
                    ),
                    4.h.verticalSpace,
                    _ContactLine(
                      icon: MyIcons.email,
                      value: appointment.patientEmail,
                    ),
                    4.h.verticalSpace,
                    _ContactLine(
                      icon: MyIcons.phoneRounded,
                      value: phone.isEmpty ? t.common.notProvided : phone,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ContactLine extends StatelessWidget {
  const _ContactLine({required this.icon, required this.value});

  final IconData icon;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 14, color: AppColors.textSecondary),
        6.w.horizontalSpace,
        Expanded(
          child: Text(
            value,
            style: context.regular12.textSecondary,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}
