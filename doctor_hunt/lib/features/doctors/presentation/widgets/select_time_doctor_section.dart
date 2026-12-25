import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/di/service_locator.dart';
import '../../../../core/models/doctor.dart';
import '../../../../core/utils/app_images.dart';
import '../../../auth/data/repositories/auth_repository.dart';
import '../../data/repositories/favorite_repository.dart';
import 'doctor_profile_header.dart';

/// Doctor summary card at the top of the select-time step, including the
/// favorite toggle wired to the repositories.
class SelectTimeDoctorSection extends StatelessWidget {
  const SelectTimeDoctorSection({
    super.key,
    required this.doctor,
    required this.clinicLocation,
    required this.isFavorite,
    required this.onFavoriteChanged,
  });

  final Doctor doctor;
  final String clinicLocation;
  final bool isFavorite;
  final ValueChanged<bool> onFavoriteChanged;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Column(
        children: [
          16.verticalSpace,
          DoctorProfileHeader(
            name: doctor.name ?? '',
            clinic: clinicLocation,
            rating: doctor.rating ?? 0,
            reviewsCount: doctor.reviewsCount,
            imagePath: doctor.imageUrl ?? AppImages.doctor,
            isFavorite: isFavorite,
            onFavoriteToggle: () async {
              final uid = sl<AuthRepository>().currentUserId;
              final doctorUid = doctor.uid;
              if (uid == null || doctorUid == null) return;
              final nowFav = await sl<FavoriteRepository>().toggleFavorite(
                patientUid: uid,
                doctorUid: doctorUid,
              );
              onFavoriteChanged(nowFav);
            },
          ),
          24.verticalSpace,
        ],
      ),
    );
  }
}
