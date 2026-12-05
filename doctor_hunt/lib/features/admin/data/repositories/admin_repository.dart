import '../../../../core/models/doctor.dart';
import '../../../../core/services/admin_service.dart';

/// Clinic-admin doctor management.
abstract interface class AdminRepository {
  Stream<List<Doctor>> watchDoctors();
  Future<bool> isAdmin(String uid);
  Future<String> createDoctor(Doctor doctor);
  Future<void> updateDoctor(String uid, Map<String, dynamic> data);
  Future<void> toggleDoctorStatus(String uid, bool isActive);
  Future<void> deleteDoctor(String uid);
}

/// [AdminRepository] backed by [AdminService].
class FirebaseAdminRepository implements AdminRepository {
  FirebaseAdminRepository(this._adminService);

  final AdminService _adminService;

  @override
  Stream<List<Doctor>> watchDoctors() => _adminService.streamDoctors();

  @override
  Future<bool> isAdmin(String uid) => _adminService.isAdmin(uid);

  @override
  Future<String> createDoctor(Doctor doctor) =>
      _adminService.createDoctor(doctor);

  @override
  Future<void> updateDoctor(String uid, Map<String, dynamic> data) =>
      _adminService.updateDoctor(uid, data);

  @override
  Future<void> toggleDoctorStatus(String uid, bool isActive) =>
      _adminService.toggleDoctorStatus(uid, isActive);

  @override
  Future<void> deleteDoctor(String uid) => _adminService.deleteDoctor(uid);
}
