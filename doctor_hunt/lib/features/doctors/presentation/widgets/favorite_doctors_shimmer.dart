import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

import '../../../../core/theme/colors.dart';

/// Skeleton list shown while favorite doctors are loading.
class FavoriteDoctorsShimmer extends StatelessWidget {
  const FavoriteDoctorsShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
      itemCount: 4,
      separatorBuilder: (context, index) => 16.verticalSpace,
      itemBuilder: (context, index) => Shimmer.fromColors(
        baseColor: AppColors.border.withValues(alpha: 0.3),
        highlightColor: AppColors.surface,
        child: Container(
          height: 104.h,
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(16.r),
          ),
        ),
      ),
    );
  }
}
