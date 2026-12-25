import 'package:cloud_firestore/cloud_firestore.dart';

/// Reads a Firestore date value, returning null when it is malformed.
DateTime? firestoreDate(dynamic value) {
  if (value is Timestamp) return value.toDate();
  if (value is DateTime) return value;
  if (value is String) return DateTime.tryParse(value);
  return null;
}
