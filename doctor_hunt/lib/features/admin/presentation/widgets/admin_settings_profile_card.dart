import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/my_icons.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/theme/style_atoms.dart';

/// Circular admin avatar: network photo when available, otherwise [fallback].
class AdminProfileAvatar extends StatelessWidget {
  const AdminProfileAvatar({
    super.key,
    required this.size,
    required this.photoUrl,
    required this.fallback,
    this.backgroundAlpha = 0.1,
  });

  final double size;
  final String? photoUrl;
  final Widget fallback;
  final double backgroundAlpha;

  @override
  Widget build(BuildContext context) {
    final hasPhoto = photoUrl != null && photoUrl!.isNotEmpty;

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: AppColors.primary.withValues(alpha: backgroundAlpha),
        image: hasPhoto
            ? DecorationImage(
                image: NetworkImage(photoUrl!),
                fit: BoxFit.cover,
              )
            : null,
      ),
      child: hasPhoto ? null : Center(child: fallback),
    );
  }
}

/// Admin profile summary card at the top of the settings list.
class AdminSettingsProfileCard extends StatelessWidget {
  const AdminSettingsProfileCard({
    super.key,
    required this.displayName,
    required this.email,
    required this.photoUrl,
  });

  final String displayName;
  final String email;
  final String? photoUrl;

  @override
  Widget build(BuildContext context) {
    return Container(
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
      child: Row(
        children: [
          AdminProfileAvatar(
            size: 48.r,
            photoUrl: photoUrl,
            fallback: Icon(MyIcons.person, color: AppColors.primary, size: 24.r),
          ),
          12.horizontalSpace,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(displayName, style: context.semiBold16.textPrimary),
                2.verticalSpace,
                Text(email, style: context.regular12.textSecondary),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
