import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/di/service_locator.dart';
import '../../../../core/models/appointment_model.dart';
import '../../../../core/routes/app_routes.dart';
import '../../../auth/data/repositories/auth_repository.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/theme/style_atoms.dart';
import '../../../../core/utils/string_utils.dart';
import '../../../../i18n/strings.g.dart';
import '../../../appointments/views/widgets/appointment_empty_state.dart';
import '../../../appointments/views/widgets/appointment_shimmer.dart';
import '../cubit/admin_appointments_cubit.dart';
import '../cubit/admin_appointments_state.dart';
import '../widgets/admin_appointment_actions.dart';
import '../widgets/admin_appointment_card.dart';
import '../widgets/admin_appointments_tab_bar.dart';
import '../../../../core/constants/my_icons.dart';

class AdminAppointmentsScreen extends StatefulWidget {
  const AdminAppointmentsScreen({super.key});

  @override
  State<AdminAppointmentsScreen> createState() =>
      _AdminAppointmentsScreenState();
}

class _AdminAppointmentsScreenState extends State<AdminAppointmentsScreen> {
  int _selectedTab = 0; // 0: All, 1: Upcoming, 2: Completed, 3: Cancelled

  /// Initials of the signed-in admin (falls back to the localized label).
  String get _adminInitials {
    final name = sl<AuthRepository>().currentUserName?.trim() ?? '';
    final label = name.isEmpty ? t.admin.settings.adminFallbackName : name;
    return StringUtils.getInitials(label);
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AdminAppointmentsCubit()..loadAppointments(),
      child: Scaffold(
        backgroundColor: AppColors.background,
        appBar: AppBar(
          backgroundColor: AppColors.primary,
          elevation: 0,
          automaticallyImplyLeading: false,
          titleSpacing: 20.w,
          title: Text(
            t.admin.appointments.title,
            style: context.bold20.copyWith(color: AppColors.textOnPrimary),
          ),
          actions: [
            // Admin Avatar 'A'
            Container(
              width: 38.r,
              height: 38.r,
              decoration: const BoxDecoration(
                color: AppColors.primaryLight,
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Text(
                  _adminInitials,
                  style: context.bold16.copyWith(color: AppColors.textOnPrimary),
                ),
              ),
            ),
            20.horizontalSpace,
          ],
        ),
        body: Column(
          children: [
            12.verticalSpace,
            //   Pill Tab Bar
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: AdminAppointmentsTabBar(
                selectedTab: _selectedTab,
                onTabSelected: (tab) => setState(() => _selectedTab = tab),
              ),
            ),
            12.verticalSpace,

            //   Tab View Content
            Expanded(
              child:
                  BlocBuilder<AdminAppointmentsCubit, AdminAppointmentsState>(
                    builder: (context, state) {
                      if (state is AdminAppointmentsLoading ||
                          state is AdminAppointmentsInitial) {
                        return const AppointmentShimmer();
                      }

                      if (state is AdminAppointmentsError) {
                        return Center(
                          child: Text(
                            state.message,
                            style: context.regular14.textSecondary,
                          ),
                        );
                      }

                      if (state is AdminAppointmentsLoaded) {
                        final appointments = _getFilteredAppointments(state);

                        if (appointments.isEmpty) {
                          return AppointmentEmptyState(
                            icon: _getEmptyIcon(),
                            title: _getEmptyTitle(),
                            subtitle: '',
                          );
                        }

                        return ListView.separated(
                          padding: EdgeInsets.symmetric(
                            horizontal: 20.w,
                            vertical: 8.h,
                          ),
                          itemCount: appointments.length,
                          separatorBuilder: (_, _) => 14.verticalSpace,
                          itemBuilder: (context, index) {
                            final appt = appointments[index];
                            return AdminAppointmentCard(
                              appointment: appt,
                              onCancel: () =>
                                  confirmAdminCancelAppointment(context, appt),
                              onComplete: () => confirmAdminCompleteAppointment(
                                context,
                                appt,
                              ),
                              onViewDetails: () {
                                context.push(
                                  AppRoutes.adminAppointmentDetails,
                                  extra: {'appointment': appt, 'isAdminView': true},
                                );
                              },
                            );
                          },
                        );
                      }

                      return const SizedBox.shrink();
                    },
                  ),
            ),
          ],
        ),
      ),
    );
  }

  List<AppointmentModel> _getFilteredAppointments(
    AdminAppointmentsLoaded state,
  ) {
    switch (_selectedTab) {
      case 1:
        return state.upcoming;
      case 2:
        return state.completed;
      case 3:
        return state.cancelled;
      case 0:
      default:
        return state.all;
    }
  }

  IconData _getEmptyIcon() {
    switch (_selectedTab) {
      case 1:
        return MyIcons.calendarTodayOutlined;
      case 2:
        return MyIcons.checkCircleOutlineRounded;
      case 3:
        return MyIcons.cancelOutlined;
      case 0:
      default:
        return MyIcons.calendarMonthRounded;
    }
  }

  String _getEmptyTitle() {
    switch (_selectedTab) {
      case 1:
        return t.admin.appointments.noUpcoming;
      case 2:
        return t.admin.appointments.noCompleted;
      case 3:
        return t.admin.appointments.noCancelled;
      case 0:
      default:
        return t.admin.appointments.noAll;
    }
  }
}
