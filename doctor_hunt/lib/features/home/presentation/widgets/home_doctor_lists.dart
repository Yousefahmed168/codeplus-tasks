import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/specializations.dart';
import '../../../../core/models/doctor.dart';
import '../../../../core/routes/app_routes.dart';
import '../../../../core/utils/app_images.dart';
import 'feature_doctor_card.dart';
import 'home_section_header.dart';
import 'popular_doctor_card.dart';

String _imageOf(Doctor doctor) =>
    (doctor.imageUrl != null && doctor.imageUrl!.isNotEmpty)
    ? doctor.imageUrl!
    : AppImages.doctor;

/// Horizontal list of the "Popular doctors" home section.
class HomePopularDoctorsList extends StatelessWidget {
  const HomePopularDoctorsList({
    super.key,
    required this.doctors,
    required this.favoriteIds,
  });

  final List<Doctor> doctors;
  final Set<String> favoriteIds;

  @override
  Widget build(BuildContext context) {
    if (doctors.isEmpty) return const HomeEmptySection();
    return SizedBox(
      height: 256.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        itemCount: doctors.length,
        separatorBuilder: (_, _) => 14.horizontalSpace,
        itemBuilder: (context, index) {
          final doctor = doctors[index];
          final isFav = doctor.uid != null && favoriteIds.contains(doctor.uid);
          return PopularDoctorCard(
            imagePath: _imageOf(doctor),
            name: doctor.name ?? '',
            specialty: specialtyLabel(doctor.specialization),
            rating: doctor.rating ?? 0,
            reviewsCount: doctor.reviewsCount,
            fee: doctor.consultationFee,
            onTap: () => context.push(
              AppRoutes.doctorDetails,
              extra: doctor.copyWith(isFavorite: isFav),
            ),
            onBookNow: () => context.push(
              AppRoutes.doctorDetails,
              extra: doctor.copyWith(isFavorite: isFav),
            ),
          );
        },
      ),
    );
  }
}

/// Horizontal list of the "Top rated doctors" home section.
class HomeTopRatedDoctorsList extends StatelessWidget {
  const HomeTopRatedDoctorsList({
    super.key,
    required this.doctors,
    required this.favoriteIds,
    required this.onFavoriteTap,
  });

  final List<Doctor> doctors;
  final Set<String> favoriteIds;
  final void Function(Doctor doctor, bool isFav) onFavoriteTap;

  @override
  Widget build(BuildContext context) {
    if (doctors.isEmpty) return const HomeEmptySection();
    return SizedBox(
      height: 135.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        itemCount: doctors.length,
        separatorBuilder: (_, _) => 10.horizontalSpace,
        itemBuilder: (context, index) {
          final doctor = doctors[index];
          final isFav = doctor.uid != null && favoriteIds.contains(doctor.uid);
          return FeatureDoctorCard(
            imagePath: _imageOf(doctor),
            name: doctor.name ?? '',
            rating: doctor.rating ?? 0,
            reviewsCount: doctor.reviewsCount,
            hourlyRate: doctor.consultationFee,
            isFavorite: isFav,
            onTap: () => context.push(
              AppRoutes.doctorDetails,
              extra: doctor.copyWith(isFavorite: isFav),
            ),
            onFavoriteTap: () => onFavoriteTap(doctor, isFav),
          );
        },
      ),
    );
  }
}
