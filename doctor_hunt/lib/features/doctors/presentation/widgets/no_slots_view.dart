import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/colors.dart';
import '../../../../core/theme/style_atoms.dart';
import '../../../../core/widgets/main_button.dart';
import '../../../../i18n/strings.g.dart';

/// Shown when the selected day has no bookable slots left.
class NoSlotsView extends StatelessWidget {
  const NoSlotsView({
    super.key,
    required this.nextLabel,
    required this.onNext,
    required this.onContactClinic,
  });

  /// Label of the next day with free slots, or null when there is none.
  final String? nextLabel;
  final VoidCallback? onNext;
  final VoidCallback onContactClinic;

  @override
  Widget build(BuildContext context) {
    final hasNext = nextLabel != null;

    return Column(
      children: [
        40.verticalSpace,
        Text(
          t.selectTime.noSlotsAvailable,
          style: context.regular14.textSecondary,
        ),
        24.verticalSpace,
        MainButton(
          text: hasNext
              ? t.selectTime.nextAvailabilityOn(date: nextLabel!)
              : t.selectTime.noUpcomingDates,
          onPressed: hasNext ? onNext : null,
          bgColor: AppColors.primary,
          textColor: AppColors.textOnPrimary,
        ),
        24.verticalSpace,
        Text(t.selectTime.or, style: context.regular14.textSecondary),
        24.verticalSpace,
        MainButton(
          text: t.selectTime.contactClinic,
          onPressed: onContactClinic,
          bgColor: AppColors.surface,
          textColor: AppColors.primary,
          borderColor: AppColors.textHint,
        ),
      ],
    );
  }
}
