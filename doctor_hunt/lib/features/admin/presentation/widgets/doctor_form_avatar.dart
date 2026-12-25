import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/my_icons.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/theme/style_atoms.dart';
import '../../../../i18n/strings.g.dart';

/// Doctor photo picker at the top of the create/edit doctor form.
class DoctorFormAvatar extends StatelessWidget {
  const DoctorFormAvatar({
    super.key,
    required this.imagePath,
    required this.existingImageUrl,
    required this.isEditMode,
    required this.onPickImage,
  });

  /// Local file path after picking a new image.
  final String? imagePath;

  /// Pre-existing network image (edit mode only).
  final String? existingImageUrl;

  final bool isEditMode;
  final VoidCallback onPickImage;

  @override
  Widget build(BuildContext context) {
    final hasExisting =
        existingImageUrl != null && existingImageUrl!.isNotEmpty;

    return Column(
      children: [
        Center(
          child: GestureDetector(
            onTap: onPickImage,
            child: Stack(
              children: [
                Container(
                  width: 100.r,
                  height: 100.r,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.primary.withValues(alpha: 0.1),
                    image: imagePath != null
                        ? DecorationImage(
                            image: kIsWeb
                                ? NetworkImage(imagePath!) as ImageProvider
                                : FileImage(File(imagePath!)),
                            fit: BoxFit.cover,
                          )
                        : (hasExisting
                              ? DecorationImage(
                                  image: CachedNetworkImageProvider(
                                    existingImageUrl!,
                                  ),
                                  fit: BoxFit.cover,
                                )
                              : null),
                  ),
                  child: imagePath == null && !hasExisting
                      ? Icon(
                          MyIcons.person,
                          color: AppColors.primary,
                          size: 40.r,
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
        ),
        8.verticalSpace,
        Center(
          child: TextButton(
            onPressed: onPickImage,
            child: Text(
              isEditMode
                  ? t.admin.createDoctor.tapPhotoToChange
                  : t.admin.createDoctor.addPhoto,
              style: context.semiBold14.copyWith(color: AppColors.primary),
            ),
          ),
        ),
      ],
    );
  }
}
