import 'package:cloud_firestore/cloud_firestore.dart';

import '../errors/exceptions.dart';
import '../models/appointment_model.dart';
import '../utils/booking_slots.dart';
import '../utils/firestore_date.dart';

/// Firestore reservations that keep one patient per doctor slot.
class BookingReservationService {
  BookingReservationService._();
  static final BookingReservationService instance =
      BookingReservationService._();

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  static const String appointmentsCollection = 'appointments';
  static const String bookingsCollection = 'bookings';

  /// Live set of reserved slot document ids for [doctorId].
  ///
  /// The booking document id is deterministic, so the UI can compute the id for
  /// any generated slot and check membership directly.
  Stream<Set<String>> streamBookedSlots(String doctorId) {
    if (doctorId.isEmpty) return Stream.value(const <String>{});
    return _firestore
        .collection(bookingsCollection)
        .where('doctorId', isEqualTo: doctorId)
        .snapshots()
        .map((snapshot) => snapshot.docs.map((doc) => doc.id).toSet());
  }

  /// Guards against reservations booked before the `bookings` collection was
  /// introduced. Queries by doctor only so no composite index is required.
  Future<void> assertNoLegacyBooking(AppointmentModel appointment) async {
    final snapshot = await _firestore
        .collection(appointmentsCollection)
        .where('doctorId', isEqualTo: appointment.doctorId)
        .get();

    final conflict = snapshot.docs.any((doc) {
      final data = doc.data();
      if (AppointmentStatus.fromString(data['status']?.toString()) !=
          AppointmentStatus.upcoming) {
        return false;
      }
      if (data['timeSlot']?.toString() != appointment.timeSlot) return false;
      final date = firestoreDate(data['date']);
      return date != null && BookingSlots.isSameDay(date, appointment.date);
    });

    if (conflict) throw SlotUnavailableException();
  }
}
