import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/my_icons.dart';
import '../../../../core/routes/app_routes.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/theme/style_atoms.dart';
import '../../../../core/widgets/custom_back_button.dart';

/// Top row of the doctor search: optional back button, title, favorites link.
class FindDoctorHeader extends StatelessWidget {
  const FindDoctorHeader({
    super.key,
    required this.title,
    required this.isTab,
  });

  final String title;
  final bool isTab;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Row(
        children: [
          if (!isTab) ...[
            CustomBackButton(
              onTap: () {
                if (context.canPop()) {
                  context.pop();
                } else {
                  context.go(AppRoutes.home);
                }
              },
            ),
            12.horizontalSpace,
          ],
          Text(title, style: context.bold20.textPrimary),
          const Spacer(),
          IconButton(
            onPressed: () => context.push(AppRoutes.favoriteDoctors),
            icon: Icon(
              MyIcons.favoriteRounded,
              color: AppColors.primary,
              size: 24.r,
            ),
          ),
        ],
      ),
    );
  }
}
