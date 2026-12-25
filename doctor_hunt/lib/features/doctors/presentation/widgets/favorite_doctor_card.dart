import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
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
import '../../../../core/utils/snack_bar_helper.dart';
import '../../../../i18n/strings.g.dart';
import '../cubit/favorite_cubit.dart';

/// Favorite doctor row; tapping opens details and the heart removes the item.
class FavoriteDoctorCard extends StatelessWidget {
  const FavoriteDoctorCard({super.key, required this.doctor});

  final Doctor doctor;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context.push(AppRoutes.doctorDetails, extra: doctor),
      child: Container(
        padding: EdgeInsets.all(12.r),
        decoration: BoxDecoration(
          color: AppColors.background,
          borderRadius: BorderRadius.circular(16.r),
          boxShadow: [
            BoxShadow(
              color: AppColors.textPrimary.withValues(alpha: 0.05),
              blurRadius: 10.r,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            _DoctorPhoto(imageUrl: doctor.imageUrl),
            16.horizontalSpace,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    doctor.name ?? '',
                    style: context.bold16.textPrimary,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  4.verticalSpace,
                  Text(
                    specialtyLabel(doctor.specialization),
                    style: context.regular14.textSecondary,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            GestureDetector(
              onTap: () => _removeFavorite(context),
              child: Icon(
                MyIcons.favoriteRounded,
                color: AppColors.error,
                size: 20.r,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _removeFavorite(BuildContext context) async {
    final doctorName = doctor.name ?? '';
    await context.read<FavoriteCubit>().removeFavorite(doctor.uid!);

    if (!context.mounted) return;
    SnackBarHelper.show(
      context,
      t.favorite.doctorRemoved(doctorName: doctorName),
      action: SnackBarAction(
        label: t.common.undo,
        textColor: AppColors.background,
        onPressed: () => context.read<FavoriteCubit>().addFavorite(doctor.uid!),
      ),
      duration: const Duration(seconds: 3),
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
              errorWidget: (context, url, error) => Image.asset(
                AppImages.doctor,
                width: 80.r,
                height: 80.r,
                fit: BoxFit.cover,
              ),
            )
          : Image.asset(
              AppImages.doctor,
              width: 80.r,
              height: 80.r,
              fit: BoxFit.cover,
            ),
    );
  }
}
