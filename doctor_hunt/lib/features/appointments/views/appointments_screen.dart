import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routes/app_routes.dart';
import '../../../core/theme/colors.dart';
import '../../../core/theme/style_atoms.dart';
import '../../../core/widgets/app_background.dart';
import '../../../core/widgets/custom_back_button.dart';
import '../../../i18n/strings.g.dart';
import '../view_models/appointments_cubit.dart';
import '../view_models/appointments_state.dart';
import 'widgets/appointment_list.dart';
import 'widgets/appointment_shimmer.dart';
import 'widgets/appointment_tab_bar.dart';
import '../../../core/constants/my_icons.dart';

class AppointmentsScreen extends StatefulWidget {
  final bool showBackButton;

  const AppointmentsScreen({super.key, this.showBackButton = true});

  @override
  State<AppointmentsScreen> createState() => _AppointmentsScreenState();
}

class _AppointmentsScreenState extends State<AppointmentsScreen> {
  int _selectedTab = 0;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AppointmentsCubit()..loadAppointments(),
      child: AppBackground(
        // Keep the keyboard inset to the inner Scaffold only.
        resizeToAvoidBottomInset: false,
        child: Scaffold(
          backgroundColor: AppColors.transparent,
          appBar: AppBar(
            backgroundColor: AppColors.transparent,
            elevation: 0,
            automaticallyImplyLeading: false,
            leading: widget.showBackButton
                ? Padding(
                    padding: EdgeInsets.only(left: 16.w),
                    child: CustomBackButton(
                      onTap: () {
                        if (context.canPop()) {
                          context.pop();
                        } else {
                          context.go(AppRoutes.home);
                        }
                      },
                    ),
                  )
                : null,
            leadingWidth: widget.showBackButton ? 64.w : 0,
            title: Text(
              t.appointments.title,
              style: context.bold20.textPrimary,
            ),
            centerTitle: false,
          ),
          body: BlocBuilder<AppointmentsCubit, AppointmentsState>(
            builder: (context, state) {
              if (state is AppointmentsLoading ||
                  state is AppointmentsInitial) {
                return const AppointmentShimmer();
              }

              if (state is AppointmentsError) {
                return Center(
                  child: Text(
                    state.message,
                    style: context.regular14.textSecondary,
                  ),
                );
              }

              if (state is AppointmentsLoaded) {
                return Column(
                  children: [
                    AppointmentTabBar(
                      selectedIndex: _selectedTab,
                      onTabChanged: (i) => setState(() => _selectedTab = i),
                    ),
                    Expanded(
                      child: IndexedStack(
                        index: _selectedTab,
                        children: [
                          AppointmentList(
                            appointments: state.upcoming,
                            emptyTitle: t.appointments.noUpcoming,
                            emptySubtitle: t.appointments.noUpcomingSubtitle,
                            emptyIcon: MyIcons.calendarTodayRounded,
                          ),
                          AppointmentList(
                            appointments: state.completed,
                            emptyTitle: t.appointments.noCompleted,
                            emptySubtitle: t.appointments.noCompletedSubtitle,
                            emptyIcon: MyIcons.checkCircleOutlineRounded,
                          ),
                          AppointmentList(
                            appointments: state.cancelled,
                            emptyTitle: t.appointments.noCancelled,
                            emptySubtitle: t.appointments.noCancelledSubtitle,
                            emptyIcon: MyIcons.cancelOutlined,
                          ),
                        ],
                      ),
                    ),
                  ],
                );
              }

              return const SizedBox.shrink();
            },
          ),
        ),
      ),
    );
  }
}
