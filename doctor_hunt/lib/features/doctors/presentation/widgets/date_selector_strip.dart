import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/colors.dart';
import '../../../../core/theme/style_atoms.dart';
import '../../../../i18n/strings.g.dart';

/// One bookable day shown in the horizontal date strip.
class DateOption {
  const DateOption({
    required this.date,
    required this.label,
    required this.slotsCount,
  });

  final DateTime date;
  final String label;
  final int slotsCount;
}

/// Horizontal list of bookable days with their remaining slot count.
class DateSelectorStrip extends StatelessWidget {
  const DateSelectorStrip({
    super.key,
    required this.options,
    required this.selectedDate,
    required this.onSelected,
  });

  final List<DateOption> options;
  final DateTime? selectedDate;
  final ValueChanged<DateOption> onSelected;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 80.h,
      child: ListView.separated(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        scrollDirection: Axis.horizontal,
        itemCount: options.length,
        separatorBuilder: (context, index) => 12.horizontalSpace,
        itemBuilder: (context, index) {
          final option = options[index];
          final isSelected = option.date == selectedDate;

          return GestureDetector(
            onTap: () => onSelected(option),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
              decoration: BoxDecoration(
                color: isSelected ? AppColors.primary : AppColors.surface,
                borderRadius: BorderRadius.circular(8.r),
                border: isSelected
                    ? null
                    : Border.all(color: AppColors.textSecondary),
                boxShadow: isSelected
                    ? [
                        BoxShadow(
                          color: AppColors.primary.withValues(alpha: 0.3),
                          blurRadius: 8.r,
                          offset: const Offset(0, 4),
                        ),
                      ]
                    : null,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    option.label,
                    style: isSelected
                        ? context.bold16.textOnPrimary
                        : context.bold16.textPrimary,
                  ),
                  4.verticalSpace,
                  Text(
                    option.slotsCount == 0
                        ? t.selectTime.noSlotsAvailable
                        : t.selectTime.slotsAvailable(count: option.slotsCount),
                    style: isSelected
                        ? context.regular12.textOnPrimary
                        : context.regular12.textSecondary,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
