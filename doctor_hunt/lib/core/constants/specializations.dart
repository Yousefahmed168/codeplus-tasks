/// Single source of truth for the medical specialties used across the whole
/// app (admin create/edit doctor, admin doctor filtering, and patient-side
/// specialty filters). Never duplicate this list in a feature.
library;

import '../../i18n/strings.g.dart';

const List<String> medicalSpecializations = [
  'Cardiologist',
  'Dermatologist',
  'Pediatrician',
  'Orthopedist',
  'Neurologist',
  'Ophthalmologist',
  'Dentist',
  'General Practitioner',
  'Psychiatrist',
  'Urologist',
  'ENT Specialist',
  'Gynecologist',
  'Pulmonologist',
  'Gastroenterologist',
  'Endocrinologist',
  'Rheumatologist',
  'Nephrologist',
  'Oncologist',
  'Hematologist',
  'Allergist',
  'Radiologist',
  'Anesthesiologist',
  'Surgeon',
  'Plastic Surgeon',
];

/// Localized display label for a stored specialty value.
///
/// Stored values stay in English (Firestore keys); only the label shown to the
/// user is translated. Unknown values fall back to the raw string.
String specialtyLabel(String? value) {
  final specialty = value?.trim();
  if (specialty == null || specialty.isEmpty) return '';
  return switch (specialty) {
    'Cardiologist' => t.specializations.cardiologist,
    'Dermatologist' => t.specializations.dermatologist,
    'Pediatrician' => t.specializations.pediatrician,
    'Orthopedist' => t.specializations.orthopedist,
    'Neurologist' => t.specializations.neurologist,
    'Ophthalmologist' => t.specializations.ophthalmologist,
    'Dentist' => t.specializations.dentist,
    'General Practitioner' => t.specializations.generalPractitioner,
    'Psychiatrist' => t.specializations.psychiatrist,
    'Urologist' => t.specializations.urologist,
    'ENT Specialist' => t.specializations.entSpecialist,
    'Gynecologist' => t.specializations.gynecologist,
    'Pulmonologist' => t.specializations.pulmonologist,
    'Gastroenterologist' => t.specializations.gastroenterologist,
    'Endocrinologist' => t.specializations.endocrinologist,
    'Rheumatologist' => t.specializations.rheumatologist,
    'Nephrologist' => t.specializations.nephrologist,
    'Oncologist' => t.specializations.oncologist,
    'Hematologist' => t.specializations.hematologist,
    'Allergist' => t.specializations.allergist,
    'Radiologist' => t.specializations.radiologist,
    'Anesthesiologist' => t.specializations.anesthesiologist,
    'Surgeon' => t.specializations.surgeon,
    'Plastic Surgeon' => t.specializations.plasticSurgeon,
    _ => specialty,
  };
}
