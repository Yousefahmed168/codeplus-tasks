import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';

import '../../../../core/constants/my_icons.dart';
import '../../../../core/models/appointment_model.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/theme/style_atoms.dart';
import '../../../../i18n/strings.g.dart';

/// Date / time / fee row plus the optional patient review quote.
class AppointmentCardDetails extends StatelessWidget {
  const AppointmentCardDetails({super.key, required this.appointment});

  final AppointmentModel appointment;

  @override
  Widget build(BuildContext context) {
    final dateStr = DateFormat('dd MMM yyyy').format(appointment.date);
    final hasReview =
        appointment.status == AppointmentStatus.completed &&
        (appointment.reviewRating != null ||
            (appointment.reviewComment != null &&
                appointment.reviewComment!.isNotEmpty));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Details Row (Date / Time / Fee)
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
          child: Row(
            children: [
              _DetailItem(
                icon: MyIcons.calendarTodayOutlined,
                label: t.admin.appointments.date,
                value: dateStr,
              ),
              _DetailItem(
                icon: MyIcons.accessTimeRounded,
                label: t.admin.appointments.time,
                value: appointment.timeSlot,
              ),
              _DetailItem(
                icon: MyIcons.attachMoneyRounded,
                label: t.admin.appointments.fee,
                value: t.common.amount(
                  amount: appointment.doctorFee.toStringAsFixed(2),
                ),
              ),
            ],
          ),
        ),

        // Review Quote (Completed & Has Review)
        if (hasReview) _ReviewQuote(appointment: appointment),
      ],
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
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            padding: EdgeInsets.all(6.r),
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: Icon(icon, size: 16.r, color: AppColors.primary),
          ),
          8.horizontalSpace,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: context.regular11.copyWith(color: AppColors.textHint),
                ),
                Text(
                  value,
                  style: context.semiBold12.textPrimary,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ReviewQuote extends StatelessWidget {
  const _ReviewQuote({required this.appointment});

  final AppointmentModel appointment;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(14.w, 0, 14.w, 12.h),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
        decoration: BoxDecoration(
          color: AppColors.background,
          borderRadius: BorderRadius.circular(10.r),
          border: Border.all(color: AppColors.divider.withValues(alpha: 0.5)),
        ),
        child: Row(
          children: [
            if (appointment.reviewRating != null) ...[
              Icon(MyIcons.starRounded, size: 16.r, color: AppColors.star),
              4.horizontalSpace,
              Text(
                appointment.reviewRating!.toStringAsFixed(1),
                style: context.semiBold12.textPrimary,
              ),
              6.horizontalSpace,
              Text('•', style: context.regular12.textHint),
              6.horizontalSpace,
            ],
            Expanded(
              child: Text(
                '"${appointment.reviewComment ?? ''}"',
                style: context.regular12.copyWith(
                  fontStyle: FontStyle.italic,
                  color: AppColors.textSecondary,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
