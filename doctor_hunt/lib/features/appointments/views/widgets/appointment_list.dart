import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/models/appointment_model.dart';
import '../../../../core/routes/app_routes.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/theme/style_atoms.dart';
import '../../../../core/utils/snack_bar_helper.dart';
import '../../../../i18n/strings.g.dart';
import '../../view_models/appointments_cubit.dart';
import 'appointment_card.dart';
import 'appointment_empty_state.dart';
import 'rate_doctor_dialog.dart';

/// One tab's list of patient appointments with its empty state.
class AppointmentList extends StatelessWidget {
  final List<AppointmentModel> appointments;
  final String emptyTitle;
  final String emptySubtitle;
  final IconData emptyIcon;

  const AppointmentList({
    super.key,
    required this.appointments,
    required this.emptyTitle,
    required this.emptySubtitle,
    required this.emptyIcon,
  });

  @override
  Widget build(BuildContext context) {
    if (appointments.isEmpty) {
      return AppointmentEmptyState(
        icon: emptyIcon,
        title: emptyTitle,
        subtitle: emptySubtitle,
      );
    }

    return ListView.separated(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 8.h),
      itemCount: appointments.length,
      separatorBuilder: (_, _) => 16.verticalSpace,
      itemBuilder: (context, index) {
        final appt = appointments[index];
        return AppointmentCard(
          appointment: appt,
          onCancel: appt.canCancel ? () => _confirmCancel(context, appt) : null,
          onViewDetails: () {
            context.push(
              AppRoutes.adminAppointmentDetails,
              extra: {'appointment': appt, 'isAdminView': false},
            );
          },
          onRate: appt.canReview ? () => _openRateDialog(context, appt) : null,
        );
      },
    );
  }

  Future<void> _confirmCancel(
    BuildContext context,
    AppointmentModel appt,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.r),
        ),
        title: Text(t.appointments.cancelConfirmTitle),
        content: Text(t.appointments.cancelConfirmMessage),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(
              t.common.cancel,
              style: context.regular14.textSecondary,
            ),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(
              t.common.confirm,
              style: context.semiBold14.copyWith(color: AppColors.error),
            ),
          ),
        ],
      ),
    );

    if (confirmed == true && context.mounted) {
      await context.read<AppointmentsCubit>().cancelAppointment(appt.id);
      if (context.mounted) {
        SnackBarHelper.show(context, t.appointments.cancelSuccess);
      }
    }
  }

  Future<void> _openRateDialog(
    BuildContext context,
    AppointmentModel appt,
  ) async {
    await RateDoctorDialog.show(
      context,
      doctorName: appt.doctorName,
      onSubmit: (rating, comment) async {
        try {
          await context.read<AppointmentsCubit>().submitReview(
            appointmentId: appt.id,
            doctorId: appt.doctorId,
            rating: rating,
            comment: comment.isEmpty ? null : comment,
          );
          if (context.mounted) {
            SnackBarHelper.show(
              context,
              t.appointments.reviewSuccess,
              color: AppColors.primary,
            );
          }
        } catch (_) {
          if (context.mounted) {
            SnackBarHelper.showError(context, t.appointments.reviewFailed);
          }
          rethrow;
        }
      },
    );
  }
}
