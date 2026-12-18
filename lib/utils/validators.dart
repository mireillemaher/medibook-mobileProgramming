import '../variant.dart';

String? validatePatientName(String? v) {
  if (v == null || v.trim().isEmpty) {
    return 'Enter the patient name';
  }
  return null;
}

String? validatePhone(String? v) {
  final value = v?.trim() ?? '';
  if (value.isEmpty) {
    return 'Enter a phone number';
  }
  if (!RegExp(r'^\d{11}$').hasMatch(value) || !value.startsWith(phonePrefix)) {
    return 'Phone must be 11 digits starting with $phonePrefix';
  }
  return null;
}

String? validateDate(String? v) {
  if (v == null || v.trim().isEmpty) {
    return 'Choose a date';
  }
  return null;
}

String? validateTime(String? v) {
  if (v == null || v.trim().isEmpty) {
    return 'Choose a time';
  }
  return null;
}
