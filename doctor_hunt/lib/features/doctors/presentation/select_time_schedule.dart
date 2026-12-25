import 'package:intl/intl.dart';

import '../../../../core/models/doctor.dart';
import '../../../../core/utils/booking_slots.dart';
import '../../../../i18n/strings.g.dart';

/// Date and slot calculations for the select-time step.
class SelectTimeSchedule {
  const SelectTimeSchedule({
    required this.doctor,
    this.bookedSlotIds = const <String>{},
  });

  /// Slots before this minute-of-day are "afternoon", the rest "evening".
  static const int afternoonCutoffMinutes = 17 * 60; // 5:00 PM

  final Doctor doctor;

  /// Reservation document ids for [doctor] (`bookings` collection).
  final Set<String> bookedSlotIds;

  /// The next bookable dates, limited to the doctor's working days.
  List<DateTime> buildAvailableDates({int maxDays = 14, int limit = 5}) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final workingDays = doctor.workingDays
        .map((day) => day.toLowerCase().trim())
        .toSet();

    final dates = <DateTime>[];
    for (var i = 0; i < maxDays && dates.length < limit; i++) {
      final date = today.add(Duration(days: i));
      final weekday = BookingSlots.weekdayNames[date.weekday - 1].toLowerCase();
      if (workingDays.isNotEmpty && !workingDays.contains(weekday)) continue;
      dates.add(date);
    }

    // Always render at least today so the empty state can explain itself.
    if (dates.isEmpty) dates.add(today);
    return dates;
  }

  /// Bookable slot labels for [date], excluding already reserved slots.
  List<String> slotsForDate(DateTime date) => BookingSlots.generate(
    doctor,
    date,
  ).where((slot) => !isSlotBooked(date, slot)).toList();

  bool isSlotBooked(DateTime date, String timeSlot) {
    final doctorId = doctor.uid;
    if (doctorId == null || doctorId.isEmpty) return false;
    return bookedSlotIds.contains(
      BookingSlots.bookingDocId(
        doctorId: doctorId,
        date: date,
        timeSlot: timeSlot,
      ),
    );
  }

  List<String> afternoonSlotsFor(DateTime date) => slotsForDate(date)
      .where(
        (label) => BookingSlots.parseMinutes(label) < afternoonCutoffMinutes,
      )
      .toList();

  List<String> eveningSlotsFor(DateTime date) => slotsForDate(date)
      .where(
        (label) => BookingSlots.parseMinutes(label) >= afternoonCutoffMinutes,
      )
      .toList();

  /// The first bookable date strictly after [from], or null if none.
  DateTime? nextAvailableDate(List<DateTime> availableDates, DateTime from) {
    for (final date in availableDates) {
      if (date.isAfter(from) && slotsForDate(date).isNotEmpty) return date;
    }
    return null;
  }

  String dateLabel(DateTime date) {
    final now = DateTime.now();
    final diff = DateTime(
      date.year,
      date.month,
      date.day,
    ).difference(DateTime(now.year, now.month, now.day)).inDays;

    final formatter = DateFormat('d MMM');
    if (diff == 0) return t.selectTime.today(date: formatter.format(date));
    if (diff == 1) return t.selectTime.tomorrow(date: formatter.format(date));
    return '${DateFormat('EEEE').format(date)}, ${formatter.format(date)}';
  }
}
