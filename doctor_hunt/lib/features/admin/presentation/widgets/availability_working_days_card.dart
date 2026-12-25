import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/colors.dart';
import '../../../../i18n/strings.g.dart';
import 'availability_day_tile.dart';

/// Card listing every weekday with a toggle, used by the availability screen.
const List<String> availabilityWeekdays = [
  'Monday',
  'Tuesday',
  'Wednesday',
  'Thursday',
  'Friday',
  'Saturday',
  'Sunday',
];

/// Localized label for a persisted weekday value (`Monday`..`Sunday`).
String availabilityDayLabel(String day) {
  switch (day) {
    case 'Monday':
      return t.admin.availability.days.monday;
    case 'Tuesday':
      return t.admin.availability.days.tuesday;
    case 'Wednesday':
      return t.admin.availability.days.wednesday;
    case 'Thursday':
      return t.admin.availability.days.thursday;
    case 'Friday':
      return t.admin.availability.days.friday;
    case 'Saturday':
      return t.admin.availability.days.saturday;
    case 'Sunday':
      return t.admin.availability.days.sunday;
    default:
      return day;
  }
}

/// Card listing every weekday with a toggle, used by the availability screen.
class AvailabilityWorkingDaysCard extends StatelessWidget {
  const AvailabilityWorkingDaysCard({
    super.key,
    required this.days,
    required this.isSelected,
    required this.onChanged,
  });

  final List<String> days;
  final bool Function(String day) isSelected;
  final void Function(String day, bool isSelected) onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        children: [
          for (final day in days)
            AvailabilityDayTile(
              label: availabilityDayLabel(day),
              isSelected: isSelected(day),
              onChanged: (v) => onChanged(day, v),
            ),
        ],
      ),
    );
  }
}
