import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/my_icons.dart';
import '../../../../core/models/appointment_model.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/theme/style_atoms.dart';
import 'appointment_status_chip.dart';

/// Doctor avatar, name, specialty and status chip at the top of a patient
/// appointment card.
class PatientAppointmentHeader extends StatelessWidget {
  const PatientAppointmentHeader({super.key, required this.appointment});

  final AppointmentModel appointment;

  @override
  Widget build(BuildContext context) {
    final imageUrl = appointment.doctorImageUrl;

    return Padding(
      padding: EdgeInsets.all(14.r),
      child: Row(
        children: [
          // Doctor avatar
          ClipRRect(
            borderRadius: BorderRadius.circular(12.r),
            child: imageUrl != null && imageUrl.isNotEmpty
                ? CachedNetworkImage(
                    imageUrl: imageUrl,
                    width: 58.r,
                    height: 58.r,
                    fit: BoxFit.cover,
                    placeholder: (_, _) => _avatarPlaceholder(),
                    errorWidget: (_, _, _) => _avatarPlaceholder(),
                  )
                : _avatarPlaceholder(),
          ),
          12.horizontalSpace,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  appointment.doctorName,
                  style: context.bold16.textPrimary,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                3.verticalSpace,
                Text(
                  appointment.doctorSpecialty ?? '',
                  style: context.regular12.textSecondary,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          AppointmentStatusChip(status: appointment.status),
        ],
      ),
    );
  }

  Widget _avatarPlaceholder() => Container(
    width: 58.r,
    height: 58.r,
    color: AppColors.primary.withValues(alpha: 0.1),
    child: Icon(MyIcons.personRounded, color: AppColors.primary, size: 30.r),
  );
}
