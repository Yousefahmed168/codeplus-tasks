import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';

import '../../../../core/constants/my_icons.dart';
import '../../../../core/constants/specializations.dart';
import '../../../../core/models/booking_draft.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/theme/style_atoms.dart';
import '../../../../i18n/strings.g.dart';

/// Read-only summary of the doctor, date, time, fee and location to book.
class ReviewSummaryCard extends StatelessWidget {
  const ReviewSummaryCard({super.key, required this.draft});

  final BookingDraft draft;

  @override
  Widget build(BuildContext context) {
    final doctor = draft.doctor;

    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadow.withValues(alpha: 0.06),
            blurRadius: 12.r,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          _SummaryRow(
            icon: MyIcons.personRounded,
            label: t.review.doctor,
            value: doctor.specialization == null
                ? (doctor.name ?? '')
                : '${doctor.name ?? ''} - ${specialtyLabel(doctor.specialization)}',
          ),
          Divider(height: 24.h, color: AppColors.divider),
          _SummaryRow(
            icon: MyIcons.calendarTodayRounded,
            label: t.review.date,
            value: DateFormat('EEEE, d MMM yyyy').format(draft.date),
          ),
          Divider(height: 24.h, color: AppColors.divider),
          _SummaryRow(
            icon: MyIcons.accessTimeRounded,
            label: t.review.time,
            value: draft.timeSlot,
          ),
          Divider(height: 24.h, color: AppColors.divider),
          _SummaryRow(
            icon: MyIcons.attachMoneyRounded,
            label: t.review.fee,
            value: t.common.amount(
              amount: doctor.consultationFee.toStringAsFixed(2),
            ),
          ),
          Divider(height: 24.h, color: AppColors.divider),
          _SummaryRow(
            icon: MyIcons.locationOnOutlined,
            label: t.review.location,
            value: draft.clinicLocation.isEmpty
                ? t.common.notProvided
                : draft.clinicLocation,
          ),
        ],
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  const _SummaryRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 18.r, color: AppColors.primary),
        10.horizontalSpace,
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: context.regular11.textHint),
              2.verticalSpace,
              Text(value, style: context.semiBold14.textPrimary),
            ],
          ),
        ),
      ],
    );
  }
}
