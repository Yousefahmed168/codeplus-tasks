import 'package:get_it/get_it.dart';

import '../repositories/media_repository.dart';
import '../services/admin_service.dart';
import '../services/appointment_service.dart';
import '../services/auth_service.dart';
import '../services/cloudinary_service.dart';
import '../services/favorite_service.dart';
import '../services/language_service.dart';
import '../services/user_service.dart';
import '../routes/session_controller.dart';
import '../../features/admin/data/repositories/admin_repository.dart';
import '../../features/admin/data/repositories/clinic_repository.dart';
import '../../features/appointments/data/repositories/appointment_repository.dart';
import '../../features/auth/data/repositories/auth_repository.dart';
import '../../features/doctors/data/repositories/doctor_repository.dart';
import '../../features/doctors/data/repositories/favorite_repository.dart';
import '../../features/patient_profile/data/repositories/patient_repository.dart';

/// Global service locator instance.
final GetIt sl = GetIt.instance;

/// Registers all application services and repositories with [sl].
/// Must be called once in [main] before [runApp].
void setupServiceLocator() {
  // Data sources
  sl.registerLazySingleton<AuthService>(() => AuthService.instance);
  sl.registerLazySingleton<UserService>(() => UserService.instance);
  sl.registerLazySingleton<FavoriteService>(() => FavoriteService.instance);
  sl.registerLazySingleton<AdminService>(() => AdminService.instance);
  sl.registerLazySingleton<AppointmentService>(
    () => AppointmentService.instance,
  );
  sl.registerLazySingleton<CloudinaryService>(() => CloudinaryService.instance);
  sl.registerLazySingleton<LanguageService>(() => LanguageService.instance);

  // Repositories — the only data dependency the feature layer uses.
  sl.registerLazySingleton<AuthRepository>(
    () => FirebaseAuthRepository(sl<AuthService>()),
  );
  sl.registerLazySingleton<DoctorRepository>(
    () => FirebaseDoctorRepository(sl<UserService>()),
  );
  sl.registerLazySingleton<FavoriteRepository>(
    () => FirebaseFavoriteRepository(sl<FavoriteService>()),
  );
  sl.registerLazySingleton<PatientRepository>(
    () => FirebasePatientRepository(sl<UserService>()),
  );
  sl.registerLazySingleton<AppointmentRepository>(
    () => FirebaseAppointmentRepository(sl<AppointmentService>()),
  );
  sl.registerLazySingleton<AdminRepository>(
    () => FirebaseAdminRepository(sl<AdminService>()),
  );
  sl.registerLazySingleton<ClinicRepository>(
    () => FirebaseClinicRepository(sl<AdminService>()),
  );
  sl.registerLazySingleton<MediaRepository>(
    () => CloudinaryMediaRepository(sl<CloudinaryService>()),
  );

  // Session (drives the router guards)
  sl.registerLazySingleton<SessionController>(
    () => SessionController(authService: sl<AuthService>()),
  );
}
