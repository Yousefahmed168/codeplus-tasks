import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/models/appointment_model.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/theme/style_atoms.dart';
import '../../../../core/widgets/custom_back_button.dart';
import '../../../../i18n/strings.g.dart';
import '../cubit/admin_appointment_details_cubit.dart';
import '../../../../core/utils/snack_bar_helper.dart';
import '../widgets/appointment_actions_bar.dart';
import '../widgets/appointment_doctor_section.dart';
import '../widgets/appointment_patient_section.dart';
import '../widgets/appointment_schedule_section.dart';

class AdminAppointmentDetailsScreen extends StatelessWidget {
  const AdminAppointmentDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final extra = GoRouterState.of(context).extra;
    AppointmentModel? appointment;
    bool isAdminView = true;

    if (extra is Map) {
      appointment = extra['appointment'] as AppointmentModel?;
      isAdminView = extra['isAdminView'] as bool? ?? true;
    } else if (extra is AppointmentModel) {
      appointment = extra;
    }

    if (appointment == null) {
      return Scaffold(
        body: Center(child: Text(t.admin.appointments.notFound)),
      );
    }
    return BlocProvider(
      create: (_) =>
          AdminAppointmentDetailsCubit(initialAppointment: appointment!),
      child: _AdminAppointmentDetailsView(isAdminView: isAdminView),
    );
  }
}

class _AdminAppointmentDetailsView extends StatelessWidget {
  const _AdminAppointmentDetailsView({this.isAdminView = true});

  final bool isAdminView;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<
      AdminAppointmentDetailsCubit,
      AdminAppointmentDetailsState
    >(
      listener: (context, state) {
        if (state.successAction == 'cancelled') {
          SnackBarHelper.show(
            context,
            t.admin.appointments.cancelSuccess,
            color: AppColors.destructiveRed,
          );
        } else if (state.successAction == 'completed') {
          SnackBarHelper.show(
            context,
            t.admin.appointments.completeSuccess,
            color: AppColors.emeraldGreen,
          );
        } else if (state.errorMessage != null) {
          SnackBarHelper.showError(context, state.errorMessage!);
        }
      },
      builder: (context, state) {
        final appointment = state.appointment;

        return Scaffold(
          backgroundColor: AppColors.mintBackground,
          appBar: AppBar(
            backgroundColor: AppColors.primary,
            elevation: 0,
            scrolledUnderElevation: 0,
            leadingWidth: 70.w,
            leading: Padding(
              padding: EdgeInsets.only(left: 16),
              child: CustomBackButton(),
            ),
            title: Text(
              t.admin.appointments.detailsTitle,
              style: context.bold18.textPrimary,
            ),
            centerTitle: false,
          ),
          body: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppointmentPatientSection(appointment: appointment),
                20.h.verticalSpace,
                AppointmentDoctorSection(appointment: appointment),
                20.h.verticalSpace,
                AppointmentScheduleSection(appointment: appointment),
                32.h.verticalSpace,
              ],
            ),
          ),
          bottomNavigationBar:
              isAdminView && appointment.status == AppointmentStatus.upcoming
              ? AppointmentActionsBar(
                  isLoading: state.isLoading,
                  onCancel: () => _confirmCancel(context),
                  onComplete: () => _confirmComplete(context),
                )
              : null,
        );
      },
    );
  }

  Future<void> _confirmCancel(BuildContext context) async {
    final cubit = context.read<AdminAppointmentDetailsCubit>();
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.r),
        ),
        title: Text(t.admin.appointments.cancelConfirmTitle),
        content: Text(t.admin.appointments.cancelConfirmMessage),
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
              style: context.semiBold14.copyWith(
                color: AppColors.destructiveRed,
              ),
            ),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      await cubit.cancelAppointment();
    }
  }

  Future<void> _confirmComplete(BuildContext context) async {
    final cubit = context.read<AdminAppointmentDetailsCubit>();
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.r),
        ),
        title: Text(t.admin.appointments.completeConfirmTitle),
        content: Text(t.admin.appointments.completeConfirmMessage),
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
              style: context.semiBold14.copyWith(color: AppColors.emeraldGreen),
            ),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      await cubit.completeAppointment();
    }
  }
}
