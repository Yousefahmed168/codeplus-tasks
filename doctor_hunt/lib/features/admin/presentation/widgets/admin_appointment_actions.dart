import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/models/appointment_model.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/utils/snack_bar_helper.dart';
import '../../../../i18n/strings.g.dart';
import '../cubit/admin_appointments_cubit.dart';
import 'admin_appointment_dialogs.dart';

/// Confirms and cancels [appt] through [AdminAppointmentsCubit].
Future<void> confirmAdminCancelAppointment(
  BuildContext context,
  AppointmentModel appt,
) async {
  final cubit = context.read<AdminAppointmentsCubit>();
  final confirmed = await showCancelAppointmentDialog(context);

  if (confirmed == true && context.mounted) {
    try {
      await cubit.cancelAppointment(appt.id);
      if (context.mounted) {
        SnackBarHelper.showError(context, t.admin.appointments.cancelSuccess);
      }
    } catch (e) {
      if (context.mounted) {
        SnackBarHelper.showError(context, t.common.errorGeneric);
      }
    }
  }
}

/// Confirms and marks [appt] completed through [AdminAppointmentsCubit].
Future<void> confirmAdminCompleteAppointment(
  BuildContext context,
  AppointmentModel appt,
) async {
  final cubit = context.read<AdminAppointmentsCubit>();
  final confirmed = await showCompleteAppointmentDialog(context);

  if (confirmed == true && context.mounted) {
    try {
      await cubit.completeAppointment(appt.id);
      if (context.mounted) {
        SnackBarHelper.show(
          context,
          t.admin.appointments.completeSuccess,
          color: AppColors.primary,
        );
      }
    } catch (e) {
      if (context.mounted) {
        SnackBarHelper.showError(context, t.common.errorGeneric);
      }
    }
  }
}
