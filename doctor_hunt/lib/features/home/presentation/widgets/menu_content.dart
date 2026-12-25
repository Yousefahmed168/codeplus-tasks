import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/my_icons.dart';
import '../../../../core/di/service_locator.dart';
import '../../../../core/routes/app_routes.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/theme/style_atoms.dart';
import '../../../../i18n/strings.g.dart';
import '../../../auth/data/repositories/auth_repository.dart';
import '../../../auth/presentation/widgets/logout_dialog.dart';
import '../cubit/home_cubit.dart';
import '../cubit/home_state.dart';
import '../pages/drawer_screen.dart';
import 'menu_entry.dart';
import 'menu_profile_header.dart';

class MenuContent extends StatelessWidget {
  const MenuContent({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => HomeCubit()..loadHomeData(),
      child: BlocBuilder<HomeCubit, HomeState>(
        builder: (context, state) {
          String? name;
          String? imageUrl;
          String? phone;

          if (state is HomeLoaded) {
            name = state.patient?.name;
            imageUrl = state.patient?.image;
            phone = state.patient?.phone;
          }
          final userName = name?.isNotEmpty == true ? name! : 'Patient User';
          final userPhone = phone?.isNotEmpty == true ? phone! : '';

          return SafeArea(
            child: Padding(
              padding: EdgeInsets.only(
                left: 24.w,
                top: 40.h,
                bottom: 40.h,
                right: 16.w,
              ),
              child: Align(
                alignment: AlignmentDirectional.topStart,
                child: SizedBox(
                  width: 0.65.sw,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Profile Row
                      MenuProfileHeader(
                        userName: userName,
                        imageUrl: imageUrl,
                        userPhone: userPhone,
                      ),
                      60.verticalSpace,
                      // Menu Items
                      MenuEntry(
                        icon: MyIcons.accountCircleRounded,
                        title: t.menu.profile,
                        onTap: () {
                          DrawerScreen.of(context)?.closeDrawer();
                          context.push(AppRoutes.patientProfile);
                        },
                      ),
                      MenuEntry(
                        icon: MyIcons.personRounded,
                        title: t.menu.home,
                        onTap: () {
                          DrawerScreen.of(context)?.closeDrawer();
                        },
                      ),
                      MenuEntry(
                        icon: MyIcons.favoriteRounded,
                        title: t.menu.favourites,
                        onTap: () {
                          DrawerScreen.of(context)?.closeDrawer();
                          context.push(AppRoutes.favoriteDoctors);
                        },
                      ),
                      MenuEntry(
                        icon: MyIcons.calendarMonthRounded,
                        title: t.menu.myAppointments,
                        onTap: () {
                          DrawerScreen.of(context)?.closeDrawer();
                          context.push(AppRoutes.patientAppointments);
                        },
                      ),
                      MenuEntry(
                        icon: MyIcons.settingsRounded,
                        title: t.menu.settings,
                        onTap: () {
                          DrawerScreen.of(context)?.closeDrawer();
                          context.push(AppRoutes.patientSettings);
                        },
                      ),
                      const Spacer(),
                      // Logout
                      InkWell(
                        onTap: () async {
                          final confirmed = await LogoutDialog.show(context);
                          if (confirmed == true) {
                            if (!context.mounted) return;
                            DrawerScreen.of(context)?.closeDrawer();
                            await sl<AuthRepository>().logout();
                            if (context.mounted) {
                              context.go(AppRoutes.role);
                            }
                          }
                        },
                        child: Padding(
                          padding: EdgeInsets.symmetric(vertical: 16.h),
                          child: Row(
                            children: [
                              Icon(
                                MyIcons.logoutRounded,
                                color: AppColors.textOnPrimary,
                                size: 24.r,
                              ),
                              16.horizontalSpace,
                              Text(
                                t.menu.logout,
                                style: context.bold18.copyWith(
                                  color: AppColors.textOnPrimary,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
