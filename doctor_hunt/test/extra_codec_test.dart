import 'dart:convert';

import 'package:doctor_hunt/core/models/appointment_model.dart';
import 'package:doctor_hunt/core/models/booking_draft.dart';
import 'package:doctor_hunt/core/models/doctor.dart';
import 'package:doctor_hunt/core/routes/extra_codec.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const codec = AppExtraCodec();

  Object? roundTrip(Object? value) =>
      codec.decode(jsonDecode(jsonEncode(codec.encode(value))));

  final doctor = Doctor(
    uid: 'doc-1',
    name: 'Dr. Sara',
    imageUrl: 'https://example.com/sara.png',
    specialization: 'Cardiology',
    rating: 4.5,
    reviewsCount: 12,
    isFavorite: true,
    consultationFee: 120,
    workingDays: const ['Monday', 'Wednesday'],
    startTime: '09:00 AM',
    endTime: '05:00 PM',
    slotDuration: 20,
    isActive: false,
  );

  test('Doctor extra round-trips as a typed object', () {
    final decoded = roundTrip(doctor);
    expect(decoded, isA<Doctor>());
    final result = decoded as Doctor;
    expect(result.uid, 'doc-1');
    expect(result.name, 'Dr. Sara');
    expect(result.specialization, 'Cardiology');
    expect(result.isFavorite, isTrue);
    expect(result.workingDays, ['Monday', 'Wednesday']);
    expect(result.slotDuration, 20);
    expect(result.isActive, isFalse);
  });

  test('BookingDraft extra round-trips as a typed object', () {
    final draft = BookingDraft(
      doctor: doctor,
      date: DateTime(2026, 12, 5),
      timeSlot: '10:30 AM',
      clinicLocation: 'Central Clinic',
    );

    final decoded = roundTrip(draft);
    expect(decoded, isA<BookingDraft>());
    final result = decoded as BookingDraft;
    expect(result.doctor.uid, 'doc-1');
    expect(result.date, DateTime(2026, 12, 5));
    expect(result.timeSlot, '10:30 AM');
    expect(result.clinicLocation, 'Central Clinic');
  });

  test('appointment map extra keeps the typed appointment and flags', () {
    final appointment = AppointmentModel(
      id: 'appt-1',
      patientId: 'patient-1',
      patientName: 'Yousef',
      patientEmail: 'yousef@gmail.com',
      doctorId: 'doc-1',
      doctorName: 'Dr. Sara',
      date: DateTime(2026, 12, 6),
      clinicLocation: 'Central Clinic',
      timeSlot: '11:00 AM',
      status: AppointmentStatus.completed,
      createdAt: DateTime(2026, 12, 1, 9),
    );

    final decoded = roundTrip({
      'appointment': appointment,
      'isAdminView': false,
    });
    expect(decoded, isA<Map>());
    final map = decoded as Map;
    final restored = map['appointment'];
    expect(restored, isA<AppointmentModel>());
    final result = restored as AppointmentModel;
    expect(result.id, 'appt-1');
    expect(result.date, DateTime(2026, 12, 6));
    expect(result.status, AppointmentStatus.completed);
    expect(map['isAdminView'], isFalse);
  });

  test('unknown extras are passed through untouched', () {
    expect(roundTrip('plain'), 'plain');
    expect(roundTrip(42), 42);
    expect(roundTrip({'nested': ['a', 1, true]}), {
      'nested': ['a', 1, true],
    });
  });
}
