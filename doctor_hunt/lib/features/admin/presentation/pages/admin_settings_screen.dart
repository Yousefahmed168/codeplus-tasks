import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/my_icons.dart';
import '../../../../core/di/service_locator.dart';
import '../../../../core/routes/app_routes.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/theme/style_atoms.dart';
import '../../../../core/utils/string_utils.dart';
import '../../../../core/widgets/language_picker_dialog.dart';
import '../../../../i18n/strings.g.dart';
import '../../../auth/data/repositories/auth_repository.dart';
import '../../../auth/presentation/widgets/logout_dialog.dart' show LogoutDialog;
import '../widgets/admin_settings_profile_card.dart';
import '../widgets/admin_settings_rows.dart';
import '../widgets/app_version_text.dart';

class AdminSettingsScreen extends StatefulWidget {
  const AdminSettingsScreen({super.key});

  @override
  State<AdminSettingsScreen> createState() => _AdminSettingsScreenState();
}

class _AdminSettingsScreenState extends State<AdminSettingsScreen> {
  @override
  Widget build(BuildContext context) {
    final user = sl<AuthRepository>();
    final rawName = user.currentUserName?.trim() ?? '';
    final displayName = rawName.isEmpty
        ? t.admin.settings.adminFallbackName
        : rawName;
    final email = user.currentUserEmail?.trim() ?? '';
    final initials = StringUtils.getInitials(displayName);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        automaticallyImplyLeading: false,
        title: Text(
          t.admin.settings.title,
          style: context.bold18.copyWith(color: AppColors.textOnPrimary),
        ),
        centerTitle: true,
        actions: [
          4.horizontalSpace,
          Padding(
            padding: EdgeInsets.only(right: 12.w),
            child: AdminProfileAvatar(
              size: 32.r,
              photoUrl: user.currentUserPhotoUrl,
              backgroundAlpha: 0.2,
              fallback: Text(
                initials,
                style: context.semiBold12.copyWith(
                  color: AppColors.textOnPrimary,
                ),
              ),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: EdgeInsets.all(16.r),
        children: [
          // Admin profile card
          AdminSettingsProfileCard(
            displayName: displayName,
            email: email.isEmpty ? t.common.notProvided : email,
            photoUrl: user.currentUserPhotoUrl,
          ),
          20.verticalSpace,

          // Admin Profile
          AdminSettingsNavRow(
            icon: MyIcons.personOutline,
            title: t.admin.settings.adminProfile,
            subtitle: t.admin.settings.adminProfileDesc,
            onTap: () => context.push(AppRoutes.editAdminProfile),
          ),
          12.verticalSpace,

          // Change Password
          AdminSettingsNavRow(
            icon: MyIcons.lockOutline,
            title: t.admin.settings.changePassword,
            subtitle: t.admin.settings.changePasswordDesc,
            onTap: () => context.push(AppRoutes.changePassword),
          ),
          12.verticalSpace,

          // Language
          AdminSettingsNavRow(
            icon: MyIcons.language,
            title: t.common.language,
            subtitle: LanguagePickerDialog.currentLabel(),
            onTap: () => LanguagePickerDialog.show(context),
          ),
          12.verticalSpace,

          // App Information
          AdminSettingsInfoRow(
            icon: MyIcons.infoOutline,
            title: t.admin.settings.appInformation,
            subtitle: t.admin.settings.appVersion,
            trailing: const AppVersionText(),
          ),
          24.verticalSpace,

          // Logout button
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: () async {
                final confirmed = await LogoutDialog.show(context);
                if (confirmed == true) {
                  await sl<AuthRepository>().logout();
                  if (!context.mounted) return;
                  context.go(AppRoutes.role);
                }
              },
              icon: Icon(MyIcons.logout, color: AppColors.error, size: 20.r),
              label: Text(
                t.common.logout,
                style: context.semiBold16.copyWith(color: AppColors.error),
              ),
              style: OutlinedButton.styleFrom(
                side: BorderSide(color: AppColors.error, width: 1.5.w),
                padding: EdgeInsets.symmetric(vertical: 14.h),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14.r),
                ),
              ),
            ),
          ),
          32.verticalSpace,
        ],
      ),
    );
  }
}
