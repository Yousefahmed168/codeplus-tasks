import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../../core/di/service_locator.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/models/appointment_model.dart';
import '../../../../core/models/booking_draft.dart';
import '../../../../core/routes/app_routes.dart';
import '../../../auth/data/repositories/auth_repository.dart';
import '../../../appointments/data/repositories/appointment_repository.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/theme/style_atoms.dart';
import '../../../../core/utils/snack_bar_helper.dart';
import '../../../../core/widgets/app_background.dart';
import '../../../../core/widgets/custom_back_button.dart';
import '../../../../core/widgets/main_button.dart';
import '../../../../i18n/strings.g.dart';
import '../widgets/appointment_success_dialog.dart';
import '../widgets/review_summary_card.dart';

/// Step 3 of the 4-step booking flow (Date -> Time -> Review -> Confirm).
///
/// Shows a read-only summary of the chosen doctor, date, time, fee and clinic
/// location, and only creates the appointment when the patient confirms.
class ReviewAppointmentScreen extends StatefulWidget {
  const ReviewAppointmentScreen({super.key, required this.draft});

  final BookingDraft draft;

  @override
  State<ReviewAppointmentScreen> createState() =>
      _ReviewAppointmentScreenState();
}

class _ReviewAppointmentScreenState extends State<ReviewAppointmentScreen> {
  bool _isBooking = false;

  Future<void> _confirm() async {
    final auth = sl<AuthRepository>();
    final patientId = auth.currentUserId;
    if (patientId == null) {
      SnackBarHelper.showWarning(context, t.common.loginRequired);
      return;
    }

    final draft = widget.draft;
    setState(() => _isBooking = true);

    try {
      final appointment = AppointmentModel(
        id: '',
        patientId: patientId,
        patientName: auth.currentUserName ?? '',
        patientEmail: auth.currentUserEmail ?? '',
        doctorId: draft.doctor.uid ?? '',
        doctorName: draft.doctor.name ?? '',
        doctorSpecialty: draft.doctor.specialization,
        doctorImageUrl: draft.doctor.imageUrl,
        doctorFee: draft.doctor.consultationFee,
        clinicLocation: draft.clinicLocation,
        date: draft.date,
        timeSlot: draft.timeSlot,
        status: AppointmentStatus.upcoming,
      );

      await sl<AppointmentRepository>().createAppointment(appointment);
      if (!mounted) return;

      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (dialogContext) => AppointmentSuccessDialog(
          doctorName: draft.doctor.name ?? '',
          date: DateFormat('d MMM yyyy').format(draft.date),
          time: draft.timeSlot,
          onDone: () {
            Navigator.of(dialogContext).pop();
            context.go(AppRoutes.home);
          },
          onEdit: () {
            Navigator.of(dialogContext).pop();
            context.pop();
          },
        ),
      );
    } on SlotUnavailableException {
      if (mounted) {
        SnackBarHelper.showError(context, t.appointments.slotUnavailable);
        context.pop();
      }
    } catch (e) {
      if (mounted) {
        SnackBarHelper.showError(context, t.appointments.bookingFailed);
      }
    } finally {
      if (mounted) setState(() => _isBooking = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final draft = widget.draft;

    return AppBackground(
      child: Scaffold(
        backgroundColor: AppColors.transparent,
        appBar: AppBar(
          elevation: 0,
          backgroundColor: AppColors.transparent,
          leading: CustomBackButton(),
          title: Text(t.review.title, style: context.bold24.textPrimary),
          centerTitle: false,
        ),
        body: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              8.verticalSpace,
              Text(t.review.subtitle, style: context.medium18.textPrimary),
              20.verticalSpace,
              ReviewSummaryCard(draft: draft),
              32.verticalSpace,
              MainButton(
                text: _isBooking ? t.review.confirming : t.review.confirm,
                onPressed: _isBooking ? null : _confirm,
                bgColor: AppColors.primary,
                textColor: AppColors.textOnPrimary,
              ),
              32.verticalSpace,
            ],
          ),
        ),
      ),
    );
  }
}
