import '../models/doctor.dart';

/// Distinct non-empty specializations in alphabetical order.
List<String> doctorSpecialtiesOf(List<Doctor> doctors) {
  final set = <String>{};
  for (final doctor in doctors) {
    final specialty = doctor.specialization?.trim();
    if (specialty != null && specialty.isNotEmpty) set.add(specialty);
  }
  return set.toList()..sort();
}
