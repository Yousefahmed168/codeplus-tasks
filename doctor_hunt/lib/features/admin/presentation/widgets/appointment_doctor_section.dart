import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/my_icons.dart';
import '../../../../core/constants/specializations.dart';
import '../../../../core/models/appointment_model.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/theme/style_atoms.dart';
import '../../../../i18n/strings.g.dart';
import 'appointment_info_card.dart';
import 'appointment_photo_avatar.dart';

/// Doctor block of the admin appointment details screen.
class AppointmentDoctorSection extends StatelessWidget {
  const AppointmentDoctorSection({super.key, required this.appointment});

  final AppointmentModel appointment;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(t.admin.appointments.doctor, style: context.bold16.textPrimary),
        8.h.verticalSpace,
        AppointmentInfoCard(
          child: Row(
            children: [
              AppointmentPhotoAvatar(
                name: appointment.doctorName,
                imageUrl: appointment.doctorImageUrl,
              ),
              14.w.horizontalSpace,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      appointment.doctorName,
                      style: context.bold16.textPrimary,
                    ),
                    4.h.verticalSpace,
                    Text(
                      specialtyLabel(appointment.doctorSpecialty),
                      style: context.regular12.textSecondary,
                    ),
                  ],
                ),
              ),
              Container(
                width: 32.w,
                height: 32.h,
                decoration: const BoxDecoration(
                  color: AppColors.mintTileBackground,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  MyIcons.verified,
                  color: AppColors.emeraldGreen,
                  size: 18,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
