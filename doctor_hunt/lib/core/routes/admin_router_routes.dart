import 'package:go_router/go_router.dart';

import '../../features/admin/presentation/pages/admin_appointment_details_screen.dart';
import '../../features/admin/presentation/pages/admin_doctor_availability_screen.dart';
import '../../features/admin/presentation/pages/admin_doctor_details_screen.dart';
import '../../features/admin/presentation/pages/admin_doctors_screen.dart';
import '../../features/admin/presentation/pages/admin_login_screen.dart';
import '../../features/admin/presentation/pages/admin_main_screen.dart';
import '../../features/admin/presentation/pages/create_doctor_screen.dart';
import '../../features/admin/presentation/pages/edit_admin_profile_screen.dart';
import '../../features/admin/presentation/pages/edit_doctor_screen.dart';
import '../../features/auth/presentation/pages/change_password_screen.dart';
import '../models/doctor.dart';
import 'app_routes.dart';
import 'route_transitions.dart';

/// Admin portal routes, in registration order.
final List<RouteBase> adminRoutes = [
  GoRoute(
    path: AppRoutes.adminLogin,
    pageBuilder: (context, state) =>
        slidePage(key: state.pageKey, child: const AdminLoginScreen()),
  ),
  GoRoute(
    path: AppRoutes.adminMain,
    pageBuilder: (context, state) =>
        slidePage(key: state.pageKey, child: const AdminMainScreen()),
  ),
  GoRoute(
    path: AppRoutes.adminDoctors,
    pageBuilder: (context, state) =>
        slidePage(key: state.pageKey, child: const AdminDoctorsScreen()),
  ),
  GoRoute(
    path: AppRoutes.createDoctor,
    pageBuilder: (context, state) =>
        slidePage(key: state.pageKey, child: const CreateDoctorScreen()),
  ),
  GoRoute(
    path: AppRoutes.editDoctor,
    pageBuilder: (context, state) {
      final doctor = state.extra as dynamic;
      return slidePage(
        key: state.pageKey,
        child: EditDoctorScreen(doctor: doctor),
      );
    },
  ),
  GoRoute(
    path: AppRoutes.adminDoctorDetails,
    pageBuilder: (context, state) {
      final doctor = state.extra as Doctor;
      return slidePage(
        key: state.pageKey,
        child: AdminDoctorDetailsScreen(doctor: doctor),
      );
    },
  ),
  GoRoute(
    path: AppRoutes.adminDoctorAvailability,
    pageBuilder: (context, state) {
      final doctor = state.extra as Doctor;
      return slidePage(
        key: state.pageKey,
        child: AdminDoctorAvailabilityScreen(doctor: doctor),
      );
    },
  ),
  GoRoute(
    path: AppRoutes.editAdminProfile,
    pageBuilder: (context, state) =>
        slidePage(key: state.pageKey, child: const EditAdminProfileScreen()),
  ),
  GoRoute(
    path: AppRoutes.changePassword,
    pageBuilder: (context, state) =>
        slidePage(key: state.pageKey, child: const ChangePasswordScreen()),
  ),
  GoRoute(
    path: AppRoutes.adminAppointmentDetails,
    pageBuilder: (context, state) {
      return slidePage(
        key: state.pageKey,
        child: AdminAppointmentDetailsScreen(),
      );
    },
  ),
];
