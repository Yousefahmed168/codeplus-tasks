import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/models/doctor.dart';
import '../select_time_schedule.dart';
import 'date_selector_strip.dart';
import 'select_time_doctor_section.dart';
import 'select_time_slots_section.dart';

/// Doctor summary, date strip and time slots of the select-time screen.
class SelectTimeBody extends StatelessWidget {
  const SelectTimeBody({
    super.key,
    required this.doctor,
    required this.clinicLocation,
    required this.isFavorite,
    required this.schedule,
    required this.selectedDate,
    required this.dateOptions,
    required this.selectedTime,
    required this.noSlotsView,
    required this.onFavoriteChanged,
    required this.onDateSelected,
    required this.onTimeSelected,
    required this.onProceed,
  });

  final Doctor doctor;
  final String clinicLocation;
  final bool isFavorite;
  final SelectTimeSchedule schedule;
  final DateTime? selectedDate;
  final List<DateOption> dateOptions;
  final String? selectedTime;
  final Widget noSlotsView;
  final ValueChanged<bool> onFavoriteChanged;
  final ValueChanged<DateOption> onDateSelected;
  final ValueChanged<String> onTimeSelected;
  final VoidCallback? onProceed;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SelectTimeDoctorSection(
          doctor: doctor,
          clinicLocation: clinicLocation,
          isFavorite: isFavorite,
          onFavoriteChanged: onFavoriteChanged,
        ),

        // Horizontal Date List
        DateSelectorStrip(
          options: dateOptions,
          selectedDate: selectedDate,
          onSelected: onDateSelected,
        ),

        32.verticalSpace,

        // Time Slots Section
        SelectTimeSlotsSection(
          dateLabel: selectedDate == null
              ? null
              : schedule.dateLabel(selectedDate!),
          afternoonSlots: selectedDate == null
              ? const []
              : schedule.afternoonSlotsFor(selectedDate!),
          eveningSlots: selectedDate == null
              ? const []
              : schedule.eveningSlotsFor(selectedDate!),
          selectedTime: selectedTime,
          onTimeSelected: onTimeSelected,
          onProceed: onProceed,
          noSlotsView: noSlotsView,
        ),
      ],
    );
  }
}
