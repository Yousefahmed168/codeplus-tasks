import '../../../../core/enums/user_role.dart';
import '../../../../core/models/patient_model.dart';
import '../../../../core/services/user_service.dart';

/// Patient profile reads and writes.
abstract interface class PatientRepository {
  Stream<PatientModel?> watchPatient(String uid);
  Future<void> updatePatient(String uid, Map<String, dynamic> data);
}

/// [PatientRepository] backed by [UserService].
class FirebasePatientRepository implements PatientRepository {
  FirebasePatientRepository(this._userService);

  final UserService _userService;

  @override
  Stream<PatientModel?> watchPatient(String uid) =>
      _userService.streamPatient(uid);

  @override
  Future<void> updatePatient(String uid, Map<String, dynamic> data) =>
      _userService.updateUser(uid, data, role: UserRole.patient);
}
