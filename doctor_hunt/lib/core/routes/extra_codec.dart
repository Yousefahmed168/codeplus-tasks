import 'dart:convert';

import '../models/appointment_model.dart';
import '../models/booking_draft.dart';
import '../models/doctor.dart';

/// JSON-safe [Codec] for `GoRouter` extras.
///
/// GoRouter serializes route state (browser history on web and state
/// restoration) even when the extra is a model object. Without a codec it
/// logs a warning and drops the extra because the model is not JSON
/// encodable. Registering this codec keeps [Doctor], [BookingDraft] and
/// appointment maps intact across a browser refresh.
class AppExtraCodec extends Codec<Object?, Object?> {
  const AppExtraCodec();

  @override
  Converter<Object?, Object?> get encoder => const _AppExtraEncoder();

  @override
  Converter<Object?, Object?> get decoder => const _AppExtraDecoder();
}

class _AppExtraEncoder extends Converter<Object?, Object?> {
  const _AppExtraEncoder();

  @override
  Object? convert(Object? input) => encode(input);

  /// Converts [value] into JSON-safe primitives. Unknown objects are passed
  /// through untouched so a future extra type never crashes navigation.
  static Object? encode(Object? value) {
    if (value == null || value is num || value is bool || value is String) {
      return value;
    }
    if (value is Doctor) {
      return {'__type': 'doctor', ...value.toJson()};
    }
    if (value is BookingDraft) {
      return {
        '__type': 'bookingDraft',
        'doctor': encode(value.doctor),
        'date': value.date.toIso8601String(),
        'timeSlot': value.timeSlot,
        'clinicLocation': value.clinicLocation,
      };
    }
    if (value is AppointmentModel) {
      return {'__type': 'appointment', 'data': _appointmentToJson(value)};
    }
    if (value is Map) {
      return {
        for (final entry in value.entries)
          entry.key.toString(): encode(entry.value),
      };
    }
    if (value is Iterable) {
      return value.map(encode).toList();
    }
    return value;
  }

  /// [AppointmentModel.toJson] targets Firestore (Timestamps, FieldValue), so
  /// a plain JSON-safe variant is built here instead.
  static Map<String, Object?> _appointmentToJson(AppointmentModel item) {
    return {
      'id': item.id,
      'patientId': item.patientId,
      'patientName': item.patientName,
      'patientEmail': item.patientEmail,
      'patientPhone': item.patientPhone,
      'doctorId': item.doctorId,
      'doctorName': item.doctorName,
      'doctorSpecialty': item.doctorSpecialty,
      'doctorImageUrl': item.doctorImageUrl,
      'doctorFee': item.doctorFee,
      'clinicLocation': item.clinicLocation,
      'date': item.date.toIso8601String(),
      'timeSlot': item.timeSlot,
      'status': item.status.name,
      'createdAt': item.createdAt?.toIso8601String(),
      'hasReviewed': item.hasReviewed,
      'reviewRating': item.reviewRating,
      'reviewComment': item.reviewComment,
    };
  }
}

class _AppExtraDecoder extends Converter<Object?, Object?> {
  const _AppExtraDecoder();

  @override
  Object? convert(Object? input) => decode(input);

  /// Rebuilds the typed extras produced by [_AppExtraEncoder.encode].
  static Object? decode(Object? value) {
    if (value is Map) {
      final map = Map<String, Object?>.from(value);
      switch (map['__type']) {
        case 'doctor':
          return Doctor.fromJson(Map<String, dynamic>.from(map));
        case 'bookingDraft':
          final doctor = decode(map['doctor']);
          if (doctor is! Doctor) return value;
          return BookingDraft(
            doctor: doctor,
            date: DateTime.parse(map['date'] as String),
            timeSlot: map['timeSlot'] as String? ?? '',
            clinicLocation: map['clinicLocation'] as String? ?? '',
          );
        case 'appointment':
          final data = map['data'];
          if (data is! Map) return value;
          return AppointmentModel.fromJson(Map<String, dynamic>.from(data));
      }
      return {
        for (final entry in map.entries) entry.key: decode(entry.value),
      };
    }
    if (value is List) {
      return value.map(decode).toList();
    }
    return value;
  }
}
