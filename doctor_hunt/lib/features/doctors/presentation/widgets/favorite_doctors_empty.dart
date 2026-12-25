import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/my_icons.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/theme/style_atoms.dart';
import '../../../../i18n/strings.g.dart';

/// Empty state shown when the patient has no favorite doctors yet.
class FavoriteDoctorsEmpty extends StatelessWidget {
  const FavoriteDoctorsEmpty({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            MyIcons.favoriteBorderRounded,
            size: 64.r,
            color: AppColors.textHint,
          ),
          16.verticalSpace,
          Text(
            t.favorite.noFavoriteDoctors,
            style: context.regular16.textSecondary,
          ),
          8.verticalSpace,
          Text(
            t.favorite.tapHeartHint,
            style: context.regular14.textHint,
          ),
        ],
      ),
    );
  }
}
