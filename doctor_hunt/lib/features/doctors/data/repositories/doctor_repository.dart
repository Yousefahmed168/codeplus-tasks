import '../../../../core/models/doctor.dart';
import '../../../../core/services/user_service.dart';

/// Read access to the patient-facing doctor catalogue.
abstract interface class DoctorRepository {
  /// Active doctors only; deactivated profiles are managed through
  /// `AdminRepository`.
  Stream<List<Doctor>> watchDoctors();
}

/// [DoctorRepository] backed by [UserService].
class FirebaseDoctorRepository implements DoctorRepository {
  FirebaseDoctorRepository(this._userService);

  final UserService _userService;

  @override
  Stream<List<Doctor>> watchDoctors() => _userService.streamDoctors();
}
