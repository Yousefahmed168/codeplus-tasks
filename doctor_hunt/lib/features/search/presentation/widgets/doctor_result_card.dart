import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:shimmer/shimmer.dart';

import '../../../../core/constants/my_icons.dart';
import '../../../../core/constants/specializations.dart';
import '../../../../core/models/doctor.dart';
import '../../../../core/routes/app_routes.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/theme/style_atoms.dart';
import '../../../../core/utils/app_images.dart';
import '../../../../i18n/strings.g.dart';

/// Search result row for a single doctor; tapping opens the doctor details.
class DoctorResultCard extends StatelessWidget {
  const DoctorResultCard({super.key, required this.doctor});

  final Doctor doctor;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context.push(AppRoutes.doctorDetails, extra: doctor),
      child: Container(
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
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _DoctorPhoto(imageUrl: doctor.imageUrl),
            12.horizontalSpace,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(doctor.name ?? '', style: context.bold16.textPrimary),
                  2.verticalSpace,
                  Text(
                    specialtyLabel(doctor.specialization),
                    style: context.regular14.primary,
                  ),
                  6.verticalSpace,
                  Row(
                    children: [
                      Icon(
                        MyIcons.starRounded,
                        size: 14.r,
                        color: AppColors.star,
                      ),
                      4.horizontalSpace,
                      Text(
                        (doctor.rating ?? 0).toStringAsFixed(1),
                        style: context.regular12.textSecondary,
                      ),
                      4.horizontalSpace,
                      Text(
                        t.home.reviewsCount(count: doctor.reviewsCount),
                        style: context.regular12.textSecondary,
                      ),
                    ],
                  ),
                  4.verticalSpace,
                  Text(
                    t.common.amount(
                      amount: doctor.consultationFee.toStringAsFixed(0),
                    ),
                    style: context.bold12.primary,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DoctorPhoto extends StatelessWidget {
  const _DoctorPhoto({required this.imageUrl});

  final String? imageUrl;

  @override
  Widget build(BuildContext context) {
    final hasImage = imageUrl != null && imageUrl!.isNotEmpty;

    return ClipRRect(
      borderRadius: BorderRadius.circular(12.r),
      child: hasImage
          ? CachedNetworkImage(
              imageUrl: imageUrl!,
              width: 80.r,
              height: 80.r,
              fit: BoxFit.cover,
              placeholder: (context, url) => Shimmer.fromColors(
                baseColor: AppColors.border.withValues(alpha: 0.3),
                highlightColor: AppColors.surface,
                child: Container(
                  width: 80.r,
                  height: 80.r,
                  color: AppColors.surface,
                ),
              ),
              errorWidget: (_, _, _) => _fallbackImage(),
            )
          : _fallbackImage(),
    );
  }

  Widget _fallbackImage() => Image.asset(
    AppImages.doctor,
    width: 80.r,
    height: 80.r,
    fit: BoxFit.cover,
  );
}
