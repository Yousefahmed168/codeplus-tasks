import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../features/appointments/views/appointments_screen.dart';
import '../../features/auth/presentation/cubit/auth_cubit.dart';
import '../../features/auth/presentation/cubit/forgot_password_cubit.dart';
import '../../features/auth/presentation/pages/forgot_password_screen.dart';
import '../../features/auth/presentation/pages/login_screen.dart';
import '../../features/auth/presentation/pages/register_screen.dart';
import '../../features/doctors/presentation/pages/doctor_details_screen.dart';
import '../../features/doctors/presentation/pages/favorite_doctors_screen.dart';
import '../../features/doctors/presentation/pages/review_appointment_screen.dart';
import '../../features/doctors/presentation/pages/select_time_screen.dart';
import '../../features/home/presentation/pages/drawer_screen.dart';
import '../../features/onboarding/onboarding_screen.dart';
import '../../features/patient_profile/presentation/pages/patient_profile_screen.dart';
import '../../features/patient_profile/presentation/pages/patient_settings_screen.dart';
import '../../features/patient_profile/presentation/pages/privacy_policy_screen.dart';
import '../../features/role/choose_role.dart';
import '../../features/search/presentation/pages/find_doctor.dart';
import '../../features/splash/splash_screen.dart';
import '../enums/doctor_sort.dart';
import '../models/booking_draft.dart';
import '../models/doctor.dart';
import 'app_routes.dart';
import 'route_transitions.dart';

/// Patient-facing routes, in registration order.
final List<RouteBase> patientRoutes = [
  GoRoute(
    path: AppRoutes.splash,
    pageBuilder: (context, state) =>
        slidePage(key: state.pageKey, child: const SplashScreen()),
  ),
  GoRoute(
    path: AppRoutes.onboarding,
    pageBuilder: (context, state) =>
        slidePage(key: state.pageKey, child: const OnboardingScreen()),
  ),
  GoRoute(
    path: AppRoutes.role,
    pageBuilder: (context, state) =>
        slidePage(key: state.pageKey, child: const ChooseRoleScreen()),
  ),
  GoRoute(
    path: AppRoutes.login,
    pageBuilder: (context, state) => slidePage(
      key: state.pageKey,
      child: BlocProvider(
        create: (_) => AuthCubit(),
        child: const LoginScreen(),
      ),
    ),
  ),
  GoRoute(
    path: AppRoutes.forgotPassword,
    pageBuilder: (context, state) => slidePage(
      key: state.pageKey,
      child: BlocProvider(
        create: (_) => ForgotPasswordCubit(),
        child: ForgotPasswordScreen(
          initialEmail: state.uri.queryParameters['email'],
        ),
      ),
    ),
  ),
  GoRoute(
    path: AppRoutes.register,
    pageBuilder: (context, state) => slidePage(
      key: state.pageKey,
      child: BlocProvider(
        create: (_) => AuthCubit(),
        child: const RegisterScreen(),
      ),
    ),
  ),
  GoRoute(
    path: AppRoutes.home,
    pageBuilder: (context, state) =>
        slidePage(key: state.pageKey, child: const DrawerScreen()),
  ),
  GoRoute(
    path: AppRoutes.doctorDetails,
    pageBuilder: (context, state) {
      final doctor = state.extra as Doctor;
      return slidePage(
        key: state.pageKey,
        child: DoctorDetailsScreen(doctor: doctor),
      );
    },
  ),
  GoRoute(
    path: AppRoutes.search,
    pageBuilder: (context, state) => slidePage(
      key: state.pageKey,
      child: FindDoctorScreen(
        sort: DoctorSort.fromQuery(state.uri.queryParameters['sort']),
      ),
    ),
  ),
  GoRoute(
    path: AppRoutes.selectTime,
    pageBuilder: (context, state) {
      final doctor = state.extra as Doctor;
      return slidePage(
        key: state.pageKey,
        child: SelectTimeScreen(doctor: doctor),
      );
    },
  ),
  GoRoute(
    path: AppRoutes.reviewAppointment,
    pageBuilder: (context, state) {
      final draft = state.extra as BookingDraft;
      return slidePage(
        key: state.pageKey,
        child: ReviewAppointmentScreen(draft: draft),
      );
    },
  ),
  GoRoute(
    path: AppRoutes.patientSettings,
    pageBuilder: (context, state) =>
        slidePage(key: state.pageKey, child: const PatientSettingsScreen()),
  ),
  GoRoute(
    path: AppRoutes.privacyPolicy,
    pageBuilder: (context, state) =>
        slidePage(key: state.pageKey, child: const PrivacyPolicyScreen()),
  ),
  GoRoute(
    path: AppRoutes.favoriteDoctors,
    pageBuilder: (context, state) =>
        slidePage(key: state.pageKey, child: const FavoriteDoctorsScreen()),
  ),
  GoRoute(
    path: AppRoutes.patientAppointments,
    pageBuilder: (context, state) =>
        slidePage(key: state.pageKey, child: const AppointmentsScreen()),
  ),
  GoRoute(
    path: AppRoutes.patientProfile,
    pageBuilder: (context, state) =>
        slidePage(key: state.pageKey, child: const PatientProfileScreen()),
  ),
];
