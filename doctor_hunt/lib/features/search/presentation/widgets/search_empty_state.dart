import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/my_icons.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/theme/style_atoms.dart';
import '../../../../i18n/strings.g.dart';

/// Shown when no doctor matches the current search / specialty filter.
class SearchEmptyState extends StatelessWidget {
  const SearchEmptyState({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            MyIcons.searchOffRounded,
            size: 64.r,
            color: AppColors.textHint.withValues(alpha: 0.5),
          ),
          16.verticalSpace,
          Text(
            t.findDoctors.noDoctorsFound,
            style: context.bold16.textSecondary,
          ),
          8.verticalSpace,
          Text(
            t.findDoctors.tryDifferentSearchTerm,
            style: context.regular14.textHint,
          ),
        ],
      ),
    );
  }
}
