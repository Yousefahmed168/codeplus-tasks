import '../../../../core/models/appointment_model.dart';
import '../../../../core/models/review_model.dart';
import '../../../../core/services/appointment_service.dart';

/// Appointment lifecycle, slot reservations and patient reviews.
abstract interface class AppointmentRepository {
  Future<String> createAppointment(AppointmentModel appointment);
  Future<void> cancelAppointment(String appointmentId);
  Future<void> completeAppointment(String appointmentId);

  Stream<Set<String>> watchBookedSlots(String doctorId);
  Stream<List<AppointmentModel>> watchPatientAppointments(String patientId);
  Stream<List<AppointmentModel>> watchAdminAppointments({
    AppointmentStatus? status,
  });
  Stream<AppointmentModel?> watchAppointmentById(String appointmentId);
  Stream<List<ReviewModel>> watchReviewsForDoctor(
    String doctorId, {
    int limit = 20,
  });

  Future<void> submitReview({
    required String appointmentId,
    required String doctorId,
    required String patientId,
    required double rating,
    String? comment,
  });
}

/// [AppointmentRepository] backed by [AppointmentService].
///
/// The booking transaction and slot reservation logic stay in the service;
/// this layer only exposes a feature-facing contract.
class FirebaseAppointmentRepository implements AppointmentRepository {
  FirebaseAppointmentRepository(this._appointmentService);

  final AppointmentService _appointmentService;

  @override
  Future<String> createAppointment(AppointmentModel appointment) =>
      _appointmentService.createAppointment(appointment);

  @override
  Future<void> cancelAppointment(String appointmentId) =>
      _appointmentService.cancelAppointment(appointmentId);

  @override
  Future<void> completeAppointment(String appointmentId) =>
      _appointmentService.completeAppointment(appointmentId);

  @override
  Stream<Set<String>> watchBookedSlots(String doctorId) =>
      _appointmentService.streamBookedSlots(doctorId);

  @override
  Stream<List<AppointmentModel>> watchPatientAppointments(String patientId) =>
      _appointmentService.streamPatientAppointments(patientId);

  @override
  Stream<List<AppointmentModel>> watchAdminAppointments({
    AppointmentStatus? status,
  }) => _appointmentService.streamAdminAppointments(status: status);

  @override
  Stream<AppointmentModel?> watchAppointmentById(String appointmentId) =>
      _appointmentService.streamAppointmentById(appointmentId);

  @override
  Stream<List<ReviewModel>> watchReviewsForDoctor(
    String doctorId, {
    int limit = 20,
  }) => _appointmentService.streamReviewsForDoctor(doctorId, limit: limit);

  @override
  Future<void> submitReview({
    required String appointmentId,
    required String doctorId,
    required String patientId,
    required double rating,
    String? comment,
  }) => _appointmentService.submitReview(
    appointmentId: appointmentId,
    doctorId: doctorId,
    patientId: patientId,
    rating: rating,
    comment: comment,
  );
}
