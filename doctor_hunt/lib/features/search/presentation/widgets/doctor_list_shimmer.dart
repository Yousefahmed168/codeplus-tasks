import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

import '../../../../core/theme/colors.dart';

/// Skeleton list shown while doctors are being fetched.
class DoctorListShimmer extends StatelessWidget {
  const DoctorListShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      itemCount: 4,
      separatorBuilder: (_, _) => 16.verticalSpace,
      itemBuilder: (_, _) => Shimmer.fromColors(
        baseColor: AppColors.border.withValues(alpha: 0.3),
        highlightColor: AppColors.surface,
        child: Container(
          height: 112.h,
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(16.r),
          ),
        ),
      ),
    );
  }
}
