import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/my_icons.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/theme/style_atoms.dart';
import '../../../../core/widgets/custom_dropdown.dart';
import '../../../../i18n/strings.g.dart';

/// Card holding the start time, end time and slot duration selectors.
class AvailabilityWorkingHoursCard extends StatelessWidget {
  const AvailabilityWorkingHoursCard({
    super.key,
    required this.startTime,
    required this.endTime,
    required this.slotDuration,
    required this.startTimeOptions,
    required this.endTimeOptions,
    required this.slotDurationOptions,
    required this.slotDurationLabel,
    required this.onStartTimeChanged,
    required this.onEndTimeChanged,
    required this.onSlotDurationChanged,
  });

  final String startTime;
  final String endTime;
  final int slotDuration;
  final List<String> startTimeOptions;
  final List<String> endTimeOptions;
  final List<int> slotDurationOptions;
  final String Function(int minutes) slotDurationLabel;
  final ValueChanged<String> onStartTimeChanged;
  final ValueChanged<String> onEndTimeChanged;
  final ValueChanged<int> onSlotDurationChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      t.admin.availability.startTime,
                      style: context.semiBold11.textSecondary,
                    ),
                    5.verticalSpace,
                    CustomDropdown<String>(
                      value: startTime,
                      isExpanded: true,
                      prefixIcon: _timeIcon(),
                      items: startTimeOptions,
                      onChanged: (v) => onStartTimeChanged(v!),
                    ),
                  ],
                ),
              ),
              16.horizontalSpace,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      t.admin.availability.endTime,
                      style: context.semiBold11.textSecondary,
                    ),
                    5.verticalSpace,
                    CustomDropdown<String>(
                      value: endTime,
                      isExpanded: true,
                      prefixIcon: _timeIcon(),
                      items: endTimeOptions,
                      onChanged: (v) => onEndTimeChanged(v!),
                    ),
                  ],
                ),
              ),
            ],
          ),
          16.verticalSpace,
          Text(
            t.admin.availability.slotDuration,
            style: context.semiBold11.textSecondary,
          ),
          5.verticalSpace,
          CustomDropdown<String>(
            value: slotDurationLabel(slotDuration),
            isExpanded: true,
            prefixIcon: _timeIcon(),
            items: slotDurationOptions.map(slotDurationLabel).toList(),
            onChanged: (v) {
              if (v == null) return;
              final minutes = slotDurationOptions.firstWhere(
                (m) => slotDurationLabel(m) == v,
                orElse: () => slotDuration,
              );
              onSlotDurationChanged(minutes);
            },
          ),
        ],
      ),
    );
  }

  Widget _timeIcon() => Padding(
    padding: EdgeInsets.symmetric(horizontal: 8.w),
    child: Icon(MyIcons.accessTime, size: 16.r, color: AppColors.primary),
  );
}
