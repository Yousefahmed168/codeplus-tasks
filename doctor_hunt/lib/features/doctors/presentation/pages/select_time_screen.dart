import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/di/service_locator.dart';
import '../../../../core/models/booking_draft.dart';
import '../../../../core/models/doctor.dart';
import '../../../../core/routes/app_routes.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/theme/style_atoms.dart';
import '../../../../core/utils/booking_slots.dart';
import '../../../../core/utils/snack_bar_helper.dart';
import '../../../../core/widgets/app_background.dart';
import '../../../../core/widgets/custom_back_button.dart';
import '../../../../core/widgets/dialogs.dart';
import '../../../../i18n/strings.g.dart';
import '../../../admin/data/repositories/clinic_repository.dart';
import '../../../appointments/data/repositories/appointment_repository.dart';
import '../../../auth/data/repositories/auth_repository.dart';
import '../../data/repositories/favorite_repository.dart';
import '../select_time_schedule.dart';
import '../widgets/date_selector_strip.dart';
import '../widgets/no_slots_view.dart';
import '../widgets/select_time_body.dart';

class SelectTimeScreen extends StatefulWidget {
  const SelectTimeScreen({super.key, required this.doctor});

  final Doctor doctor;

  @override
  State<SelectTimeScreen> createState() => _SelectTimeScreenState();
}

class _SelectTimeScreenState extends State<SelectTimeScreen> {
  late SelectTimeSchedule _schedule;
  late List<DateTime> _availableDates;
  DateTime? _selectedDate;
  String? _selectedTime;
  String _clinicLocation = '';
  bool _isFavorite = false;

  StreamSubscription<Set<String>>? _bookedSlotsSubscription;

  @override
  void initState() {
    super.initState();
    _schedule = SelectTimeSchedule(doctor: widget.doctor);
    _availableDates = _schedule.buildAvailableDates();
    _selectedDate = _availableDates.firstWhere(
      (date) => _schedule.slotsForDate(date).isNotEmpty,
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
        !_schedule.isSlotBooked(date, slot) &&
        ids.contains(
          BookingSlots.bookingDocId(
            doctorId: doctorUid,
            date: date,
            timeSlot: slot,
          ),
        );
    setState(() {
      _schedule = SelectTimeSchedule(doctor: widget.doctor, bookedSlotIds: ids);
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

  List<DateOption> _buildDateOptions() => [
    for (final date in _availableDates)
      DateOption(
        date: date,
        label: _schedule.dateLabel(date),
        slotsCount: _schedule.slotsForDate(date).length,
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
    final next = selected == null
        ? null
        : _schedule.nextAvailableDate(_availableDates, selected);

    return NoSlotsView(
      nextLabel: next == null ? null : _schedule.dateLabel(next),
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
    final selectedDate = _selectedDate;

    return AppBackground(
      child: Scaffold(
        backgroundColor: AppColors.transparent,
        appBar: AppBar(
          elevation: 0,
          backgroundColor: AppColors.transparent,
          leading: CustomBackButton(),
          title: Text(t.selectTime.title, style: context.bold24.textPrimary),
          centerTitle: false,
        ),
        body: SelectTimeBody(
          doctor: widget.doctor,
          clinicLocation: _clinicLocation,
          isFavorite: _isFavorite,
          schedule: _schedule,
          selectedDate: selectedDate,
          dateOptions: _buildDateOptions(),
          selectedTime: _selectedTime,
          noSlotsView: _buildNoSlotsView(context),
          onFavoriteChanged: (value) {
            if (mounted) setState(() => _isFavorite = value);
          },
          onDateSelected: _selectDate,
          onTimeSelected: _selectTime,
          onProceed: _selectedTime != null ? _openReview : null,
        ),
      ),
    );
  }
}
