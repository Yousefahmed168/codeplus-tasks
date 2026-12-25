import 'dart:async';

import 'package:doctor_hunt/core/enums/user_role.dart';
import 'package:doctor_hunt/core/models/appointment_model.dart';
import 'package:doctor_hunt/core/models/doctor.dart';
import 'package:doctor_hunt/core/models/patient_model.dart';
import 'package:doctor_hunt/core/models/review_model.dart';
import 'package:doctor_hunt/core/repositories/media_repository.dart';
import 'package:doctor_hunt/core/services/auth_service.dart';
import 'package:doctor_hunt/features/admin/data/repositories/admin_repository.dart';
import 'package:doctor_hunt/features/admin/data/repositories/clinic_repository.dart';
import 'package:doctor_hunt/features/appointments/data/repositories/appointment_repository.dart';
import 'package:doctor_hunt/features/auth/data/repositories/auth_repository.dart';
import 'package:doctor_hunt/features/doctors/data/repositories/doctor_repository.dart';
import 'package:doctor_hunt/features/doctors/data/repositories/favorite_repository.dart';
import 'package:doctor_hunt/features/patient_profile/data/repositories/patient_repository.dart';

/// Hand-rolled test doubles for the repository contracts.
///
/// Every fake `implements` its interface and relies on `noSuchMethod` for the
/// members a given test does not exercise.

/// Minimal [AuthService] double.
///
/// Only needed where production code still requires the service directly
/// (`SessionController`), not by the feature layer.
class FakeAuthService implements AuthService {
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}


class FakeAuthRepository implements AuthRepository {
  String? currentUserIdValue;
  String? currentUserNameValue;
  String? currentUserEmailValue;
  String? currentUserPhotoUrlValue;
  UserRole? roleValue;
  Object? loginError;
  Object? registerError;
  Object? resetPasswordError;
  bool logoutCalled = false;
  EmailChangeResult emailChangeResult = EmailChangeResult.verificationSent;
  final List<String> resetEmails = <String>[];

  @override
  bool get isSignedIn => currentUserIdValue != null;

  @override
  String? get currentUserId => currentUserIdValue;

  @override
  String? get currentUserName => currentUserNameValue;

  @override
  String? get currentUserEmail => currentUserEmailValue;

  @override
  String? get currentUserPhotoUrl => currentUserPhotoUrlValue;

  @override
  Future<UserRole?> signInWithGoogle() async => roleValue;

  @override
  Future<UserRole?> getUserRole(String uid) async => roleValue;

  @override
  Future<void> login({required String email, required String password}) async {
    if (loginError != null) throw loginError!;
  }

  @override
  Future<void> loginAdmin({
    required String email,
    required String password,
  }) async {
    if (loginError != null) throw loginError!;
  }

  @override
  Future<void> registerPatient({
    required String name,
    required String email,
    required String password,
    required String phone,
  }) async {
    if (registerError != null) throw registerError!;
  }

  @override
  Future<void> sendPasswordResetEmail(String email) async {
    if (resetPasswordError != null) throw resetPasswordError!;
    resetEmails.add(email);
  }

  @override
  Future<void> logout() async {
    logoutCalled = true;
    currentUserIdValue = null;
  }

  @override
  Future<void> updateDisplayName(String name) async {
    currentUserNameValue = name;
  }

  @override
  Future<void> updatePhotoUrl(String url) async {}

  @override
  Future<EmailChangeResult> changeEmail(String email) async =>
      emailChangeResult;

  @override
  String messageForError(Object error) => error.toString();
}

class FakeDoctorRepository implements DoctorRepository {
  final StreamController<List<Doctor>> _controller =
      StreamController<List<Doctor>>.broadcast();
  final List<List<Doctor>> emissions = <List<Doctor>>[];

  void emitDoctors(List<Doctor> doctors) {
    emissions.add(doctors);
    _controller.add(doctors);
  }

  Future<void> dispose() => _controller.close();

  @override
  Stream<List<Doctor>> watchDoctors() => _controller.stream;
}

class FakeFavoriteRepository implements FavoriteRepository {
  final List<({String patientUid, String doctorUid})> toggles =
      <({String patientUid, String doctorUid})>[];
  final List<({String patientUid, String doctorUid})> added =
      <({String patientUid, String doctorUid})>[];
  final Set<String> favoriteIds = <String>{};
  bool isFavoritedValue = false;

  @override
  Stream<Set<String>> watchFavoriteIds(String patientUid) =>
      Stream<Set<String>>.value(favoriteIds);

  @override
  Future<bool> isFavorited({
    required String patientUid,
    required String doctorUid,
  }) async => isFavoritedValue;

  @override
  Future<bool> toggleFavorite({
    required String patientUid,
    required String doctorUid,
  }) async {
    toggles.add((patientUid: patientUid, doctorUid: doctorUid));
    return true;
  }

  @override
  Future<void> addFavorite({
    required String patientUid,
    required String doctorUid,
  }) async {
    added.add((patientUid: patientUid, doctorUid: doctorUid));
  }

  @override
  Future<void> removeFavorite({
    required String patientUid,
    required String doctorUid,
  }) async {}
}

class FakePatientRepository implements PatientRepository {
  final List<Map<String, dynamic>> updates = <Map<String, dynamic>>[];

  @override
  Stream<PatientModel?> watchPatient(String uid) =>
      const Stream<PatientModel?>.empty();

  @override
  Future<void> updatePatient(String uid, Map<String, dynamic> data) async {
    updates.add(data);
  }
}

/// Appointment repository double driven by broadcast streams the test controls.
class FakeAppointmentRepository implements AppointmentRepository {
  final StreamController<List<AppointmentModel>> _controller =
      StreamController<List<AppointmentModel>>.broadcast();
  final StreamController<Set<String>> _bookedSlotsController =
      StreamController<Set<String>>.broadcast();

  final List<String> cancelledIds = <String>[];
  final List<String> completedIds = <String>[];
  final List<AppointmentModel> created = <AppointmentModel>[];
  final List<Map<String, Object?>> reviews = <Map<String, Object?>>[];

  void emitAppointments(List<AppointmentModel> appointments) =>
      _controller.add(appointments);

  void emitBookedSlots(Set<String> bookingIds) =>
      _bookedSlotsController.add(bookingIds);

  Future<void> dispose() async {
    await _controller.close();
    await _bookedSlotsController.close();
  }

  @override
  Future<String> createAppointment(AppointmentModel appointment) async {
    created.add(appointment);
    return 'appointment-${created.length}';
  }

  @override
  Future<void> cancelAppointment(String appointmentId) async {
    cancelledIds.add(appointmentId);
  }

  @override
  Future<void> completeAppointment(String appointmentId) async {
    completedIds.add(appointmentId);
  }

  @override
  Stream<Set<String>> watchBookedSlots(String doctorId) =>
      _bookedSlotsController.stream;

  @override
  Stream<List<AppointmentModel>> watchPatientAppointments(String patientId) =>
      _controller.stream;

  @override
  Stream<List<AppointmentModel>> watchAdminAppointments({
    AppointmentStatus? status,
  }) => _controller.stream;

  @override
  Stream<AppointmentModel?> watchAppointmentById(String appointmentId) =>
      const Stream<AppointmentModel?>.empty();

  @override
  Stream<List<ReviewModel>> watchReviewsForDoctor(
    String doctorId, {
    int limit = 20,
  }) => const Stream<List<ReviewModel>>.empty();

  @override
  Future<void> submitReview({
    required String appointmentId,
    required String doctorId,
    required String patientId,
    required double rating,
    String? comment,
  }) async {
    reviews.add({
      'appointmentId': appointmentId,
      'doctorId': doctorId,
      'patientId': patientId,
      'rating': rating,
      'comment': comment,
    });
  }
}

/// Admin repository double that records destructive actions.
class FakeAdminRepository implements AdminRepository {
  final List<String> deletedUids = <String>[];
  final List<({String uid, bool isActive})> statusChanges =
      <({String uid, bool isActive})>[];
  final List<Doctor> createdDoctors = <Doctor>[];
  final List<({String uid, Map<String, dynamic> data})> updates =
      <({String uid, Map<String, dynamic> data})>[];

  @override
  Stream<List<Doctor>> watchDoctors() =>
      const Stream<List<Doctor>>.empty();

  @override
  Future<bool> isAdmin(String uid) async => true;

  @override
  Future<String> createDoctor(Doctor doctor) async {
    createdDoctors.add(doctor);
    return 'doctor-${createdDoctors.length}';
  }

  @override
  Future<void> updateDoctor(String uid, Map<String, dynamic> data) async {
    updates.add((uid: uid, data: data));
  }

  @override
  Future<void> deleteDoctor(String uid) async {
    deletedUids.add(uid);
  }

  @override
  Future<void> toggleDoctorStatus(String uid, bool isActive) async {
    statusChanges.add((uid: uid, isActive: isActive));
  }
}

class FakeClinicRepository implements ClinicRepository {
  String location = 'Central Clinic Location';

  @override
  Stream<String> watchCentralClinicLocation() => Stream<String>.value(location);

  @override
  Future<String> getCentralClinicLocation() async => location;

  @override
  Future<void> updateCentralClinicLocation(String location) async {
    this.location = location;
  }
}

class FakeMediaRepository implements MediaRepository {
  final List<String> uploadedPaths = <String>[];

  @override
  Future<String> uploadImage({required String filePath, String? folder}) async {
    uploadedPaths.add(filePath);
    return 'https://cdn.test/${uploadedPaths.length}';
  }

  @override
  Future<String> uploadImageBytes({
    required List<int> bytes,
    required String fileName,
    String? folder,
  }) async {
    uploadedPaths.add(fileName);
    return 'https://cdn.test/${uploadedPaths.length}';
  }
}
