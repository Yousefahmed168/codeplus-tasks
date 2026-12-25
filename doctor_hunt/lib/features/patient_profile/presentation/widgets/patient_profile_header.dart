import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/my_icons.dart';
import '../../../../core/models/patient_model.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/theme/style_atoms.dart';
import '../../../../core/widgets/custom_back_button.dart';
import '../../../../i18n/strings.g.dart';

/// Gradient header of the patient profile: title row and editable avatar.
class PatientProfileHeader extends StatelessWidget {
  const PatientProfileHeader({
    super.key,
    required this.patient,
    required this.localImagePath,
    required this.onAvatarTap,
    required this.isTab,
    required this.onSettingsTap,
  });

  final PatientModel? patient;
  final String? localImagePath;
  final VoidCallback onAvatarTap;
  final bool isTab;
  final VoidCallback onSettingsTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.only(
        top: 52.h,
        left: 20.w,
        right: 20.w,
        bottom: 26.h,
      ),
      decoration: BoxDecoration(
        gradient: AppColors.primaryGradient,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(30.r),
          bottomRight: Radius.circular(30.r),
        ),
      ),
      child: Column(
        children: [
          Row(
            children: [
              if (isTab) SizedBox(width: 40.w) else const CustomBackButton(),
              Expanded(
                child: Text(
                  t.patientProfile.title,
                  textAlign: TextAlign.center,
                  style: context.bold18.copyWith(
                    color: AppColors.textOnPrimary,
                  ),
                ),
              ),
              if (isTab)
                IconButton(
                  onPressed: onSettingsTap,
                  icon: Icon(
                    MyIcons.settingsRounded,
                    color: AppColors.textOnPrimary,
                    size: 24.r,
                  ),
                )
              else
                SizedBox(width: 40.w),
            ],
          ),
          22.verticalSpace,
          _ProfileAvatar(
            imageUrl: patient?.image ?? '',
            localImagePath: localImagePath,
            onTap: onAvatarTap,
          ),
        ],
      ),
    );
  }
}

class _ProfileAvatar extends StatelessWidget {
  const _ProfileAvatar({
    required this.imageUrl,
    required this.localImagePath,
    required this.onTap,
  });

  final String imageUrl;
  final String? localImagePath;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Stack(
        children: [
          Container(
            width: 104.r,
            height: 104.r,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.surface,
              border: Border.all(color: AppColors.surface, width: 3.w),
              boxShadow: [
                BoxShadow(
                  color: AppColors.textPrimary.withValues(alpha: 0.12),
                  blurRadius: 10.r,
                  offset: Offset(0, 4.h),
                ),
              ],
            ),
            child: ClipOval(child: _buildImage()),
          ),
          Positioned(
            bottom: 2.r,
            right: 2.r,
            child: Container(
              padding: EdgeInsets.all(6.r),
              decoration: const BoxDecoration(
                color: AppColors.surface,
                shape: BoxShape.circle,
              ),
              child: Icon(
                MyIcons.cameraAltRounded,
                size: 16.r,
                color: AppColors.primary,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildImage() {
    if (localImagePath != null) {
      return Image.file(File(localImagePath!), fit: BoxFit.cover);
    }
    if (imageUrl.isNotEmpty) {
      return CachedNetworkImage(
        imageUrl: imageUrl,
        fit: BoxFit.cover,
        placeholder: (_, _) => _fallbackIcon(),
        errorWidget: (_, _, _) => _fallbackIcon(),
      );
    }
    return _fallbackIcon();
  }

  Widget _fallbackIcon() =>
      Icon(MyIcons.personRounded, size: 50.r, color: AppColors.primary);
}
