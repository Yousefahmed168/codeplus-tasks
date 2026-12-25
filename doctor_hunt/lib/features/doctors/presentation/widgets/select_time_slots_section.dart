import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/colors.dart';
import '../../../../core/theme/style_atoms.dart';
import '../../../../core/widgets/main_button.dart';
import '../../../../i18n/strings.g.dart';
import 'time_slot_group.dart';

/// Scrollable time-slot picker shown below the date strip.
///
/// Renders the afternoon/evening slot groups and the proceed button, or
/// [noSlotsView] when the selected day has no bookable slots.
class SelectTimeSlotsSection extends StatelessWidget {
  const SelectTimeSlotsSection({
    super.key,
    required this.dateLabel,
    required this.afternoonSlots,
    required this.eveningSlots,
    required this.selectedTime,
    required this.onTimeSelected,
    required this.onProceed,
    required this.noSlotsView,
  });

  final String? dateLabel;
  final List<String> afternoonSlots;
  final List<String> eveningSlots;
  final String? selectedTime;
  final ValueChanged<String> onTimeSelected;
  final VoidCallback? onProceed;
  final Widget noSlotsView;

  @override
  Widget build(BuildContext context) {
    final hasSlots = afternoonSlots.isNotEmpty || eveningSlots.isNotEmpty;

    return Expanded(
      child: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            if (dateLabel != null) ...[
              Text(dateLabel!, style: context.bold20.textPrimary),
              24.verticalSpace,
            ],

            if (hasSlots) ...[
              if (afternoonSlots.isNotEmpty)
                TimeSlotGroup(
                  title: t.selectTime.afternoonSlots(
                    count: afternoonSlots.length,
                  ),
                  slots: afternoonSlots,
                  selectedTime: selectedTime,
                  onSelected: onTimeSelected,
                ),
              if (eveningSlots.isNotEmpty)
                TimeSlotGroup(
                  title: t.selectTime.eveningSlots(count: eveningSlots.length),
                  slots: eveningSlots,
                  selectedTime: selectedTime,
                  onSelected: onTimeSelected,
                ),

              // Proceed to the Review step (step 3 of 4).
              MainButton(
                text: t.selectTime.proceed,
                bgColor: selectedTime != null
                    ? AppColors.primary
                    : AppColors.textSecondary,
                onPressed: selectedTime != null ? onProceed : null,
              ),
            ] else
              noSlotsView,
            100.verticalSpace, // extra scroll padding
          ],
        ),
      ),
    );
  }
}
