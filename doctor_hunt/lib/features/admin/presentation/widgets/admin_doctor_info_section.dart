import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/my_icons.dart';
import '../../../../core/constants/specializations.dart';
import '../../../../core/models/doctor.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/theme/style_atoms.dart';
import '../../../../i18n/strings.g.dart';

/// Read-only card with specialty, rating, review count and consultation fee.
class AdminDoctorInfoSection extends StatelessWidget {
  const AdminDoctorInfoSection({super.key, required this.doctor});

  final Doctor doctor;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: AppColors.textPrimary.withValues(alpha: 0.05),
            blurRadius: 10.r,
            offset: Offset(0, 2.h),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _InfoRow(
            icon: MyIcons.medicalServicesOutlined,
            label: t.admin.doctorDetails.specialty,
            value: specialtyLabel(doctor.specialization),
          ),
          Divider(height: 32.h, color: AppColors.border),
          _InfoRow(
            icon: MyIcons.starBorder,
            label: t.doctorDetails.reviews,
            value: '${doctor.rating ?? 0.0}',
          ),
          Divider(height: 32.h, color: AppColors.border),
          _InfoRow(
            icon: MyIcons.rateReviewRounded,
            label: t.admin.doctorDetails.reviewCount,
            value: '${doctor.reviewsCount}',
          ),
          Divider(height: 32.h, color: AppColors.border),
          _InfoRow(
            icon: MyIcons.attachMoney,
            label: t.admin.createDoctor.feeLabel,
            value: t.common.amount(
              amount: doctor.consultationFee.toStringAsFixed(2),
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({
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
      children: [
        Container(
          padding: EdgeInsets.all(8.r),
          decoration: BoxDecoration(
            color: AppColors.primary.withValues(alpha: 0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: AppColors.primary, size: 20.r),
        ),
        16.horizontalSpace,
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: context.regular12.textSecondary),
              4.verticalSpace,
              Text(value, style: context.semiBold14.textPrimary),
            ],
          ),
        ),
      ],
    );
  }
}
