String? requiredField(String? v) =>
    (v == null || v.trim().isEmpty) ? 'Required' : null;

final _email = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
final _studentNo = RegExp(r'^\d{4}-\d{5}$');

String? validateEmail(String? v) {
  if (requiredField(v) != null) return 'Required';
  return _email.hasMatch(v!.trim()) ? null : 'Enter a valid email';
}

String? validateStudentNo(String? v) {
  if (requiredField(v) != null) return 'Required';
  return _studentNo.hasMatch(v!.trim()) ? null : 'Use the format 2024-12345';
}

String? validatePassword(String? v) {
  if (v == null || v.isEmpty) return 'Required';
  return v.length >= 8 ? null : 'Use at least 8 characters';
}

String? validateConfirm(String? v, String password) {
  if (v == null || v.isEmpty) return 'Required';
  return v == password ? null : 'Passwords do not match';
}