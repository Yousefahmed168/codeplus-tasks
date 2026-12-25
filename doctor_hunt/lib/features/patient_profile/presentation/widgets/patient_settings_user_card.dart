import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:shimmer/shimmer.dart';

import '../../../../core/constants/my_icons.dart';
import '../../../../core/models/patient_model.dart';
import '../../../../core/routes/app_routes.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/theme/style_atoms.dart';
import '../../../../i18n/strings.g.dart';

/// Quick information card: avatar, name and email. Tapping opens the profile.
class PatientSettingsUserCard extends StatelessWidget {
  const PatientSettingsUserCard({
    super.key,
    required this.patient,
    required this.isLoading,
  });

  final PatientModel? patient;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    final name = patient?.name?.trim() ?? '';
    final email = patient?.email?.trim() ?? '';
    final imageUrl = patient?.image ?? '';

    return InkWell(
      onTap: () => context.push(AppRoutes.patientProfile),
      borderRadius: BorderRadius.circular(16.r),
      child: Container(
        padding: EdgeInsets.all(16.r),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(color: AppColors.border),
          boxShadow: [
            BoxShadow(
              color: AppColors.textPrimary.withValues(alpha: 0.04),
              blurRadius: 10.r,
              offset: Offset(0, 2.h),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 52.r,
              height: 52.r,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.surfaceVariant,
              ),
              child: ClipOval(
                child: imageUrl.isNotEmpty
                    ? CachedNetworkImage(
                        imageUrl: imageUrl,
                        fit: BoxFit.cover,
                        placeholder: (_, _) => _fallbackAvatar(),
                        errorWidget: (_, _, _) => _fallbackAvatar(),
                      )
                    : _fallbackAvatar(),
              ),
            ),
            14.horizontalSpace,
            Expanded(
              child: isLoading
                  ? Shimmer.fromColors(
                      baseColor: AppColors.surfaceVariant,
                      highlightColor: AppColors.surface,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _placeholderBox(120.w, 14.h),
                          8.verticalSpace,
                          _placeholderBox(160.w, 12.h),
                        ],
                      ),
                    )
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          name.isEmpty ? t.common.notProvided : name,
                          style: context.semiBold16.textPrimary,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        2.verticalSpace,
                        Text(
                          email.isEmpty ? t.common.notProvided : email,
                          style: context.regular12.textSecondary,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
            ),
            8.horizontalSpace,
            Icon(
              MyIcons.chevronRightRounded,
              color: AppColors.textHint,
              size: 22.r,
            ),
          ],
        ),
      ),
    );
  }

  Widget _fallbackAvatar() => Icon(
    MyIcons.personRounded,
    color: AppColors.primary,
    size: 28.r,
  );

  Widget _placeholderBox(double width, double height) => Container(
    width: width,
    height: height,
    decoration: BoxDecoration(
      color: AppColors.surfaceVariant,
      borderRadius: BorderRadius.circular(6.r),
    ),
  );
}
