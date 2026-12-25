import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

import '../../core/constants/my_icons.dart';
import '../../core/routes/app_routes.dart';
import '../../core/theme/style_atoms.dart';
import '../../core/utils/app_images.dart';
import '../../core/utils/snack_bar_helper.dart';
import '../../core/widgets/widgets.dart';
import '../../i18n/strings.g.dart';
import 'widgets/role_card.dart';

enum AppRole { patient, admin }

class ChooseRoleScreen extends StatefulWidget {
  const ChooseRoleScreen({super.key});

  @override
  State<ChooseRoleScreen> createState() => _ChooseRoleScreenState();
}

class _ChooseRoleScreenState extends State<ChooseRoleScreen> {
  AppRole? _selectedRole;

  void _onContinue() {
    if (_selectedRole == null) return;
    if (_selectedRole == AppRole.admin) {
      context.go(AppRoutes.adminLogin);
    } else {
      context.go(AppRoutes.login);
    }
  }

  @override
  Widget build(BuildContext context) {
    return DoubleBackToExit(
      child: AppBackground(
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Logo
                32.verticalSpace,
                SvgPicture.asset(AppImages.logo, width: 56.r, height: 56.r),
                8.verticalSpace,
                Text(t.common.appName, style: context.bold24.textPrimary),

                // Title & subtitle
                32.verticalSpace,
                Text(
                  t.roleSelection.title,
                  style: context.semiBold20.textPrimary,
                ),
                8.verticalSpace,
                Text(
                  t.roleSelection.subtitle,
                  style: context.regular14.textSecondary,
                  textAlign: TextAlign.center,
                ),

                // Role cards
                32.verticalSpace,
                RoleCard(
                  selected: _selectedRole == AppRole.patient,
                  icon: MyIcons.personOutlineRounded,
                  title: t.roleSelection.roles.patient.title,
                  description: t.roleSelection.roles.patient.description,
                  onTap: () => setState(() => _selectedRole = AppRole.patient),
                ),

                16.verticalSpace,
                RoleCard(
                  selected: _selectedRole == AppRole.admin,
                  icon: MyIcons.adminPanelSettingsOutlined,
                  title: t.admin.chooseRole.title,
                  description: t.admin.chooseRole.description,
                  onTap: () => setState(() => _selectedRole = AppRole.admin),
                ),

                const Spacer(),

                // Continue button
                MainButton(
                  text: t.common.continueBtn,
                  onPressed: _selectedRole != null
                      ? _onContinue
                      : () {
                          SnackBarHelper.showError(
                            context,
                            t.roleSelection.errorNoRole,
                          );
                        },
                ),
                32.verticalSpace,
              ],
            ),
          ),
        ),
      ),
    );
  }
}
