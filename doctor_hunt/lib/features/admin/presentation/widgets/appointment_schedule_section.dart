import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';

import '../../../../core/constants/my_icons.dart';
import '../../../../core/models/appointment_model.dart';
import '../../../../core/theme/style_atoms.dart';
import '../../../../i18n/strings.g.dart';
import 'appointment_detail_tile.dart';
import 'appointment_info_card.dart';
import 'appointment_status_pill.dart';

/// Date, time, fee and location block of the admin appointment details screen.
class AppointmentScheduleSection extends StatelessWidget {
  const AppointmentScheduleSection({super.key, required this.appointment});

  final AppointmentModel appointment;

  @override
  Widget build(BuildContext context) {
    final date = DateFormat('dd MMM yyyy').format(appointment.date);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              t.admin.appointments.appointment,
              style: context.bold16.textPrimary,
            ),
            AppointmentStatusPill(status: appointment.status),
          ],
        ),
        8.h.verticalSpace,
        AppointmentInfoCard(
          padding: EdgeInsets.all(12.w),
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: AppointmentDetailTile(
                      icon: MyIcons.calendar,
                      label: t.admin.appointments.date.toUpperCase(),
                      value: date,
                    ),
                  ),
                  10.w.horizontalSpace,
                  Expanded(
                    child: AppointmentDetailTile(
                      icon: MyIcons.clock,
                      label: t.admin.appointments.time.toUpperCase(),
                      value: appointment.timeSlot,
                    ),
                  ),
                ],
              ),
              10.h.verticalSpace,
              AppointmentDetailTile(
                icon: MyIcons.fee,
                label: t.admin.appointments.consultationFee.toUpperCase(),
                value: t.common.amount(
                  amount: appointment.doctorFee.toStringAsFixed(2),
                ),
              ),
              10.h.verticalSpace,
              AppointmentDetailTile(
                icon: MyIcons.location,
                label: t.admin.appointments.clinicLocation.toUpperCase(),
                value: appointment.clinicLocation,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
