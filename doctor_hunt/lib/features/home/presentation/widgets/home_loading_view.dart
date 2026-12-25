import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

import '../../../../core/theme/colors.dart';
import '../../../../core/widgets/doctor_shimmer.dart';
import '../../../../i18n/strings.g.dart';
import 'home_section_header.dart';

/// Skeleton shown while the home screen fetches specialties and doctors.
class HomeLoadingView extends StatelessWidget {
  const HomeLoadingView({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: 40.h,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            itemCount: 4,
            separatorBuilder: (_, _) => 8.horizontalSpace,
            itemBuilder: (_, _) => Shimmer.fromColors(
              baseColor: AppColors.surfaceVariant,
              highlightColor: AppColors.surface,
              child: Container(
                width: 90.w,
                height: 40.h,
                decoration: BoxDecoration(
                  color: AppColors.surfaceVariant,
                  borderRadius: BorderRadius.circular(20.r),
                ),
              ),
            ),
          ),
        ),
        24.verticalSpace,
        HomeSectionHeader(title: t.home.popularDoctor),
        12.verticalSpace,
        SizedBox(
          height: 256.h,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            physics: const NeverScrollableScrollPhysics(),
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            itemCount: 3,
            separatorBuilder: (_, _) => 14.horizontalSpace,
            itemBuilder: (_, _) => const DoctorCardShimmer(),
          ),
        ),
      ],
    );
  }
}
