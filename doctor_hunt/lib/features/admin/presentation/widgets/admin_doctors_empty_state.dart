import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../core/theme/style_atoms.dart';
import '../../../../core/utils/app_images.dart';
import '../../../../i18n/strings.g.dart';

/// Placeholder shown when the admin doctors list has no matching entries.
class AdminDoctorsEmptyState extends StatelessWidget {
  const AdminDoctorsEmptyState({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.only(top: 60.h),
        child: Column(
          children: [
            SvgPicture.asset(AppImages.logo, width: 80.r, height: 80.r),
            16.verticalSpace,
            Text(
              t.admin.doctors.noDoctorsFound,
              style: context.semiBold16.textSecondary,
            ),
          ],
        ),
      ),
    );
  }
}
