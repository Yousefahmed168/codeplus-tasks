import '../widgets/doctor_profile_header.dart';

import 'dart:async';

import '../../../../core/routes/app_routes.dart';
import '../../../../core/widgets/custom_back_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../../core/di/service_locator.dart';
import '../../../../core/models/booking_draft.dart';
import '../../../admin/data/repositories/clinic_repository.dart';
import '../../../appointments/data/repositories/appointment_repository.dart';
import '../../../auth/data/repositories/auth_repository.dart';
import '../../data/repositories/favorite_repository.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/theme/style_atoms.dart';
import '../../../../core/utils/booking_slots.dart';
import '../../../../core/widgets/app_background.dart';
import '../../../../core/widgets/dialogs.dart';
import '../../../../core/widgets/main_button.dart';
import '../../../../core/models/doctor.dart';
import '../../../../i18n/strings.g.dart';
import '../../../../core/utils/snack_bar_helper.dart';
import '../../../../core/utils/app_images.dart';
import '../widgets/date_selector_strip.dart';
import '../widgets/no_slots_view.dart';
import '../widgets/time_slot_group.dart';

class SelectTimeScreen extends StatefulWidget {
  const SelectTimeScreen({super.key, required this.doctor});

  final Doctor doctor;

  @override
  State<SelectTimeScreen> createState() => _SelectTimeScreenState();
}

class _SelectTimeScreenState extends State<SelectTimeScreen> {
  /// Slots before this minute-of-day are "afternoon", the rest "evening".
  static const int _afternoonCutoffMinutes = 17 * 60; // 5:00 PM

  late List<DateTime> _availableDates;
  DateTime? _selectedDate;
  String? _selectedTime;
  String _clinicLocation = '';
  bool _isFavorite = false;

  /// Reservation document ids for [widget.doctor] (`bookings` collection).
  Set<String> _bookedSlotIds = const <String>{};
  StreamSubscription<Set<String>>? _bookedSlotsSubscription;

  @override
  void initState() {
    super.initState();
    _availableDates = _buildAvailableDates();
    _selectedDate = _availableDates.firstWhere(
      (date) => _slotsForDate(date).isNotEmpty,
      orElse: () => _availableDates.first,
    );

    _startWatchingBookedSlots();

    sl<ClinicRepository>().getCentralClinicLocation().then((loc) {
      if (mounted) setState(() => _clinicLocation = loc);
    });

    final uid = sl<AuthRepository>().currentUserId;
    final doctorUid = widget.doctor.uid;
    if (uid != null && doctorUid != null) {
      sl<FavoriteRepository>()
          .isFavorited(patientUid: uid, doctorUid: doctorUid)
          .then((val) {
            if (mounted) setState(() => _isFavorite = val);
          });
    }
  }

  @override
  void dispose() {
    _stopWatchingBookedSlots();
    super.dispose();
  }

  /// Live reservation feed for the doctor's bookable slots.
  ///
  /// Safe to call repeatedly: an existing subscription is cancelled first.
  void _startWatchingBookedSlots() {
    final doctorUid = widget.doctor.uid;
    if (!sl<AuthRepository>().isSignedIn ||
        doctorUid == null ||
        doctorUid.isEmpty) {
      return;
    }

    _stopWatchingBookedSlots();
    _bookedSlotsSubscription = sl<AppointmentRepository>()
        .watchBookedSlots(doctorUid)
        .listen(
          (ids) => _onBookedSlots(doctorUid, ids),
          onError: _onBookedSlotsError,
        );
  }

  void _stopWatchingBookedSlots() {
    _bookedSlotsSubscription?.cancel();
    _bookedSlotsSubscription = null;
  }

  void _onBookedSlots(String doctorUid, Set<String> ids) {
    if (!mounted) return;
    final date = _selectedDate;
    final slot = _selectedTime;
    final lostSelection =
        date != null &&
        slot != null &&
        !_isSlotBooked(date, slot) &&
        ids.contains(
          BookingSlots.bookingDocId(
            doctorId: doctorUid,
            date: date,
            timeSlot: slot,
          ),
        );
    setState(() {
      _bookedSlotIds = ids;
      if (lostSelection) _selectedTime = null;
    });
    if (lostSelection) {
      SnackBarHelper.showWarning(context, t.selectTime.slotJustBooked);
    }
  }

  void _onBookedSlotsError(Object error, StackTrace stackTrace) {
    debugPrint(
      'SelectTimeScreen: booked slots stream error '
      '(${error.runtimeType}): $error',
    );
    debugPrintStack(stackTrace: stackTrace);
  }

  /// Opens the review step and pauses the reservation feed while it is open.
  ///
  /// The booking being created would otherwise arrive on this stream and look
  /// like another patient taking the slot, which cleared the selection and
  /// showed a false "just booked" warning over the success dialog.
  Future<void> _openReview() async {
    if (!sl<AuthRepository>().isSignedIn) {
      SnackBarHelper.showWarning(context, t.common.loginRequired);
      return;
    }

    _stopWatchingBookedSlots();
    await context.push(
      AppRoutes.reviewAppointment,
      extra: BookingDraft(
        doctor: widget.doctor,
        date: _selectedDate!,
        timeSlot: _selectedTime!,
        clinicLocation: _clinicLocation,
      ),
    );
    if (!mounted) return;
    _startWatchingBookedSlots();
  }

  /// The next bookable dates, limited to the doctor's working days.
  List<DateTime> _buildAvailableDates({int maxDays = 14, int limit = 5}) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final workingDays = widget.doctor.workingDays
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
  List<String> _slotsForDate(DateTime date) => BookingSlots.generate(
    widget.doctor,
    date,
  ).where((slot) => !_isSlotBooked(date, slot)).toList();

  bool _isSlotBooked(DateTime date, String timeSlot) {
    final doctorId = widget.doctor.uid;
    if (doctorId == null || doctorId.isEmpty) return false;
    return _bookedSlotIds.contains(
      BookingSlots.bookingDocId(
        doctorId: doctorId,
        date: date,
        timeSlot: timeSlot,
      ),
    );
  }

  List<String> _afternoonSlotsFor(DateTime date) => _slotsForDate(date)
      .where(
        (label) => BookingSlots.parseMinutes(label) < _afternoonCutoffMinutes,
      )
      .toList();

  List<String> _eveningSlotsFor(DateTime date) => _slotsForDate(date)
      .where(
        (label) => BookingSlots.parseMinutes(label) >= _afternoonCutoffMinutes,
      )
      .toList();

  /// The first bookable date strictly after [from], or null if none.
  DateTime? _nextAvailableDate(DateTime from) {
    for (final date in _availableDates) {
      if (date.isAfter(from) && _slotsForDate(date).isNotEmpty) return date;
    }
    return null;
  }

  String _getDateLabel(DateTime date) {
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

  List<DateOption> _buildDateOptions() => [
    for (final date in _availableDates)
      DateOption(
        date: date,
        label: _getDateLabel(date),
        slotsCount: _slotsForDate(date).length,
      ),
  ];

  void _selectTime(String time) => setState(() => _selectedTime = time);

  void _selectDate(DateOption option) {
    setState(() {
      _selectedDate = option.date;
      _selectedTime = null;
    });
  }

  Widget _buildNoSlotsView(BuildContext context) {
    final selected = _selectedDate;
    final next = selected == null ? null : _nextAvailableDate(selected);

    return NoSlotsView(
      nextLabel: next == null ? null : _getDateLabel(next),
      onNext: next == null
          ? null
          : () => setState(() {
              _selectedDate = next;
              _selectedTime = null;
            }),
      onContactClinic: () => showMyDialog(
        context,
        t.selectTime.clinicLocationLabel(location: _clinicLocation),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    var scaffold = Scaffold(
      backgroundColor: AppColors.transparent,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: AppColors.transparent,
        leading: CustomBackButton(),
        title: Text(t.selectTime.title, style: context.bold24.textPrimary),
        centerTitle: false,
      ),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: Column(
              children: [
                16.verticalSpace,
                DoctorProfileHeader(
                  name: widget.doctor.name ?? '',
                  clinic: _clinicLocation,
                  rating: widget.doctor.rating ?? 0,
                  reviewsCount: widget.doctor.reviewsCount,
                  imagePath: widget.doctor.imageUrl ?? AppImages.doctor,
                  isFavorite: _isFavorite,
                  onFavoriteToggle: () async {
                    final uid = sl<AuthRepository>().currentUserId;
                    final doctorUid = widget.doctor.uid;
                    if (uid == null || doctorUid == null) return;
                    final nowFav = await sl<FavoriteRepository>().toggleFavorite(
                      patientUid: uid,
                      doctorUid: doctorUid,
                    );
                    if (mounted) setState(() => _isFavorite = nowFav);
                  },
                ),
                24.verticalSpace,
              ],
            ),
          ),

          // Horizontal Date List
          DateSelectorStrip(
            options: _buildDateOptions(),
            selectedDate: _selectedDate,
            onSelected: _selectDate,
          ),

          32.verticalSpace,

          // Time Slots Section
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  if (_selectedDate != null) ...[
                    Text(
                      _getDateLabel(_selectedDate!),
                      style: context.bold20.textPrimary,
                    ),
                    24.verticalSpace,
                  ],

                  if (_selectedDate != null &&
                      _slotsForDate(_selectedDate!).isNotEmpty) ...[
                    if (_afternoonSlotsFor(_selectedDate!).isNotEmpty)
                      TimeSlotGroup(
                        title: t.selectTime.afternoonSlots(
                          count: _afternoonSlotsFor(_selectedDate!).length,
                        ),
                        slots: _afternoonSlotsFor(_selectedDate!),
                        selectedTime: _selectedTime,
                        onSelected: _selectTime,
                      ),
                    if (_eveningSlotsFor(_selectedDate!).isNotEmpty)
                      TimeSlotGroup(
                        title: t.selectTime.eveningSlots(
                          count: _eveningSlotsFor(_selectedDate!).length,
                        ),
                        slots: _eveningSlotsFor(_selectedDate!),
                        selectedTime: _selectedTime,
                        onSelected: _selectTime,
                      ),

                    // Proceed to the Review step (step 3 of 4).
                    MainButton(
                      text: t.selectTime.proceed,
                      bgColor: _selectedTime != null
                          ? AppColors.primary
                          : AppColors.textSecondary,
                      onPressed: _selectedTime != null ? _openReview : null,
                    ),
                  ] else
                    _buildNoSlotsView(context),
                  100.verticalSpace, // extra scroll padding
                ],
              ),
            ),
          ),
        ],
      ),
    );
    return AppBackground(child: scaffold);
  }
}
