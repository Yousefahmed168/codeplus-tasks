import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';

import '../../../../core/constants/my_icons.dart';
import '../../../../core/models/appointment_model.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/theme/style_atoms.dart';
import '../../../../i18n/strings.g.dart';

/// Two-row date / time / patient / fee grid of a patient appointment card.
class PatientAppointmentDetails extends StatelessWidget {
  const PatientAppointmentDetails({super.key, required this.appointment});

  final AppointmentModel appointment;

  @override
  Widget build(BuildContext context) {
    final dateStr = DateFormat('dd MMM yyyy').format(appointment.date);

    return Padding(
      padding: EdgeInsets.fromLTRB(14.w, 12.h, 14.w, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              _DetailItem(
                icon: MyIcons.calendarTodayRounded,
                label: t.appointments.appointmentDate,
                value: dateStr,
              ),
              20.horizontalSpace,
              _DetailItem(
                icon: MyIcons.accessTimeRounded,
                label: t.appointments.appointmentTime,
                value: appointment.timeSlot,
              ),
            ],
          ),
          8.verticalSpace,
          Row(
            children: [
              _DetailItem(
                icon: MyIcons.personOutlineRounded,
                label: t.appointments.patient,
                value: appointment.patientName,
              ),
              20.horizontalSpace,
              _DetailItem(
                icon: MyIcons.attachMoneyRounded,
                label: t.appointments.consultationFee,
                value: t.common.amount(
                  amount: appointment.doctorFee.toStringAsFixed(2),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _DetailItem extends StatelessWidget {
  const _DetailItem({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 14.r, color: AppColors.textSecondary),
          5.horizontalSpace,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: context.regular11.textHint),
                Text(value, style: context.semiBold12.textPrimary),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
