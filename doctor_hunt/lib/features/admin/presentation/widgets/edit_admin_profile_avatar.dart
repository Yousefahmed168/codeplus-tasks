import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/my_icons.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/theme/style_atoms.dart';
import '../../../../i18n/strings.g.dart';

/// Tappable avatar with a camera badge for picking a new admin photo.
class EditAdminProfileAvatar extends StatelessWidget {
  const EditAdminProfileAvatar({
    super.key,
    required this.imagePath,
    required this.photoUrl,
    required this.initials,
    required this.onTap,
  });

  final String? imagePath;
  final String? photoUrl;
  final String initials;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final localPath = imagePath;
    final remoteUrl = photoUrl;
    final hasRemote = remoteUrl != null && remoteUrl.isNotEmpty;

    return Column(
      children: [
        GestureDetector(
          onTap: onTap,
          child: Stack(
            children: [
              Container(
                width: 100.r,
                height: 100.r,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.primary.withValues(alpha: 0.1),
                  image: localPath != null
                      ? DecorationImage(
                          image: FileImage(File(localPath)),
                          fit: BoxFit.cover,
                        )
                      : (hasRemote
                            ? DecorationImage(
                                image: NetworkImage(remoteUrl),
                                fit: BoxFit.cover,
                              )
                            : null),
                ),
                child: localPath == null && !hasRemote
                    ? Center(
                        child: Text(
                          initials,
                          style: context.bold28.copyWith(
                            color: AppColors.primary,
                          ),
                        ),
                      )
                    : null,
              ),
              Positioned(
                bottom: 0,
                right: 0,
                child: Container(
                  padding: EdgeInsets.all(6.r),
                  decoration: const BoxDecoration(
                    color: AppColors.primary,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    MyIcons.cameraAlt,
                    color: AppColors.textOnPrimary,
                    size: 16.r,
                  ),
                ),
              ),
            ],
          ),
        ),
        8.verticalSpace,
        Text(
          t.admin.editProfile.tapPhotoToChange,
          style: context.regular12.primary,
        ),
      ],
    );
  }
}
