import '../../../../core/services/admin_service.dart';

/// The single central clinic location shown across the app.
abstract interface class ClinicRepository {
  Stream<String> watchCentralClinicLocation();
  Future<String> getCentralClinicLocation();
  Future<void> updateCentralClinicLocation(String location);
}

/// [ClinicRepository] backed by [AdminService].
class FirebaseClinicRepository implements ClinicRepository {
  FirebaseClinicRepository(this._adminService);

  final AdminService _adminService;

  @override
  Stream<String> watchCentralClinicLocation() =>
      _adminService.streamCentralClinicLocation();

  @override
  Future<String> getCentralClinicLocation() =>
      _adminService.getCentralClinicLocation();

  @override
  Future<void> updateCentralClinicLocation(String location) =>
      _adminService.updateCentralClinicLocation(location);
}
