import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/style_atoms.dart';
import 'time_slot_chip.dart';

/// Title plus the wrap of slot chips for one part of the day.
class TimeSlotGroup extends StatelessWidget {
  const TimeSlotGroup({
    super.key,
    required this.title,
    required this.slots,
    required this.selectedTime,
    required this.onSelected,
  });

  final String title;
  final List<String> slots;
  final String? selectedTime;
  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: context.bold18.textPrimary),
        16.verticalSpace,
        Wrap(
          spacing: 12.w,
          runSpacing: 12.h,
          children: [
            for (final time in slots)
              TimeSlotChip(
                time: time,
                isSelected: time == selectedTime,
                onTap: () => onSelected(time),
              ),
          ],
        ),
        32.verticalSpace,
      ],
    );
  }
}
