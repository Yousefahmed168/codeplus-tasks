import '../enums/doctor_sort.dart';

class AppRoutes {
  AppRoutes._();
  static const String splash = '/';
  static const String onboarding = '/onboarding';
  static const String role = '/role';
  static const String login = '/login';
  static const String forgotPassword = '/forgot-password';
  static const String register = '/register';
  static const String home = '/home';
  static const String doctorDetails = '/doctor-details';
  static const String search = '/search';
  static const String selectTime = '/select-time';
  static const String reviewAppointment = '/review-appointment';
  static const String patientSettings = '/patient-settings';
  static const String privacyPolicy = '/privacy-policy';
  static const String patientAppointments = '/patient-appointments';
  static const String favoriteDoctors = '/favorite-doctors';
  static const String patientProfile = '/profile';

  /// Search route pre-sorted for a Home "See all" link.
  static String searchFor(DoctorSort sort) => '$search?sort=${sort.queryValue}';

  /// Forgot-password route, optionally prefilled with the login email.
  static String forgotPasswordWithEmail(String email) {
    final trimmed = email.trim();
    if (trimmed.isEmpty) return forgotPassword;
    return Uri(
      path: forgotPassword,
      queryParameters: {'email': trimmed},
    ).toString();
  }

  // Admin routes
  static const String adminLogin = '/admin/login';
  static const String adminMain = '/admin/main';
  static const String adminDoctors = '/admin/doctors';
  static const String createDoctor = '/admin/create-doctor';
  static const String editDoctor = '/admin/edit-doctor';
  static const String adminSettings = '/admin/settings';
  static const String adminDoctorDetails = '/admin/doctor-details';
  static const String adminDoctorAvailability = '/admin/doctor-availability';
  static const String editAdminProfile = '/admin/edit-profile';
  static const String changePassword = '/change-password';
  static const String adminAppointmentDetails = '/admin/appointment-details';
}
