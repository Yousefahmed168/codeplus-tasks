import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/my_icons.dart';
import '../../../../core/routes/app_routes.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/theme/style_atoms.dart';
import '../../../../core/utils/snack_bar_helper.dart';
import '../../../../core/widgets/custom_back_button.dart';
import '../../../../core/widgets/language_picker_dialog.dart';
import '../../../../i18n/strings.g.dart';
import '../../../auth/presentation/widgets/logout_dialog.dart';
import '../cubit/patient_settings_cubit.dart';
import '../cubit/patient_settings_state.dart';
import '../widgets/patient_settings_logout_button.dart';
import '../widgets/patient_settings_rows.dart';
import '../widgets/patient_settings_user_card.dart';

/// Patient settings screen.
///
/// Used as the settings tab of the main shell, and as a pushed route from the
/// drawer. The back button only appears when the route can be popped.
class PatientSettingsScreen extends StatelessWidget {
  const PatientSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => PatientSettingsCubit()..loadSettings(),
      child: const _PatientSettingsView(),
    );
  }
}

class _PatientSettingsView extends StatelessWidget {
  const _PatientSettingsView();

  @override
  Widget build(BuildContext context) {
    final canPop = Navigator.canPop(context);

    return BlocListener<PatientSettingsCubit, PatientSettingsState>(
      listenWhen: (previous, current) =>
          current.error != null && previous.error != current.error,
      listener: (context, state) {
        SnackBarHelper.showError(context, state.error!);
      },
      child: Scaffold(
        backgroundColor: AppColors.background,
        appBar: AppBar(
          backgroundColor: AppColors.transparent,
          elevation: 0,
          scrolledUnderElevation: 0,
          automaticallyImplyLeading: false,
          leadingWidth: canPop ? 70.w : 0,
          leading: canPop
              ? Padding(
                  padding: EdgeInsets.only(left: 16.w),
                  child: const CustomBackButton(),
                )
              : null,
          titleSpacing: canPop ? 0 : 20.w,
          title: Text(
            t.patientSettings.title,
            style: context.bold18.textPrimary,
          ),
          centerTitle: false,
        ),
        body: BlocBuilder<PatientSettingsCubit, PatientSettingsState>(
          builder: (context, state) {
            return ListView(
              padding: EdgeInsets.fromLTRB(20.w, 8.h, 20.w, 24.h),
              children: [
                PatientSettingsUserCard(
                  patient: state.patient,
                  isLoading: state.isLoading,
                ),
                24.verticalSpace,

                // ----- Account settings -----
                PatientSettingsSectionHeader(
                  title: t.patientSettings.accountSettings,
                ),
                12.verticalSpace,
                PatientSettingsActionRow(
                  icon: MyIcons.lockOutlineRounded,
                  iconBackground: AppColors.settingsIconRed,
                  title: t.patientSettings.changePassword,
                  onTap: () => context.push(AppRoutes.changePassword),
                ),
                10.verticalSpace,
                PatientSettingsSwitchRow(
                  icon: MyIcons.notificationsNoneRounded,
                  iconBackground: AppColors.primary,
                  title: t.patientSettings.notifications,
                  value: state.notificationsEnabled,
                  onChanged: (value) => context
                      .read<PatientSettingsCubit>()
                      .toggleNotifications(value),
                ),
                10.verticalSpace,
                PatientSettingsActionRow(
                  icon: MyIcons.language,
                  iconBackground: AppColors.settingsIconBlue,
                  title: t.common.language,
                  onTap: () => LanguagePickerDialog.show(context),
                ),
                10.verticalSpace,
                PatientSettingsActionRow(
                  icon: MyIcons.privacyTipOutlined,
                  iconBackground: AppColors.settingsIconOrange,
                  title: t.patientSettings.privacyPolicy,
                  onTap: () => context.push(AppRoutes.privacyPolicy),
                ),

                28.verticalSpace,

                // ----- More options -----
                PatientSettingsSectionHeader(
                  title: t.patientSettings.moreOptions,
                ),
                12.verticalSpace,
                PatientSettingsValueRow(
                  title: t.patientSettings.buildVersion,
                  value: state.appVersion,
                ),

                32.verticalSpace,
                PatientSettingsLogoutButton(
                  isBusy: state.isLoggingOut,
                  onTap: () => _handleLogout(context),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Future<void> _handleLogout(BuildContext context) async {
    final cubit = context.read<PatientSettingsCubit>();
    final confirmed = await LogoutDialog.show(context);
    if (confirmed != true) return;
    await cubit.logout();
    if (!context.mounted) return;
    context.go(AppRoutes.role);
  }
}
