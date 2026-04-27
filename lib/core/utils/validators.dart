/// Pure validation helpers for the sign-up form. Return `null` when valid.
abstract final class Validators {
  static const int _nameMinLen = 2;
  static const int _nameMaxLen = 120;

  static const int _addressMinLen = 5;
  static const int _addressMaxLen = 250;

  static const int _passwordMinLen = 8;
  static const int _passwordMaxLen = 128;

  static const int _phoneMinDigits = 10;
  static const int _phoneMaxDigits = 15;

  static final RegExp _emailPattern = RegExp(
    r'^[a-zA-Z0-9.!#$%&'
    '*+/=?^_`{|}~-]+@'
    r'[a-zA-Z\d](?:[a-zA-Z\d-]{0,61}[a-zA-Z\d])?'
    r'(?:\.[a-zA-Z\d](?:[a-zA-Z\d-]{0,61}[a-zA-Z\d])?)+$',
  );

  static String? fullName(String? raw) {
    final v = raw?.trim() ?? '';
    if (v.isEmpty) {
      return 'Full name is required';
    }
    if (v.length < _nameMinLen) {
      return 'Name is too short';
    }
    if (v.length > _nameMaxLen) {
      return 'Name is too long';
    }
    return null;
  }

  static String? email(String? raw) {
    final v = raw?.trim() ?? '';
    if (v.isEmpty) {
      return 'Email is required';
    }
    if (!_emailPattern.hasMatch(v)) {
      return 'Enter a valid email address';
    }
    return null;
  }

  static String? phone(String? raw) {
    final v = raw?.trim() ?? '';
    if (v.isEmpty) {
      return 'Phone is required';
    }
    final digits = v.replaceAll(RegExp(r'\D'), '');
    if (digits.length < _phoneMinDigits || digits.length > _phoneMaxDigits) {
      return 'Enter a valid phone number';
    }
    return null;
  }

  static String? password(String? raw) {
    final v = raw ?? '';
    if (v.isEmpty) {
      return 'Password is required';
    }
    if (v.length < _passwordMinLen) {
      return 'Use at least $_passwordMinLen characters';
    }
    if (v.length > _passwordMaxLen) {
      return 'Password is too long';
    }
    if (!RegExp(r'\d').hasMatch(v)) {
      return 'Include at least one number';
    }
    if (!RegExp(r'\D').hasMatch(v)) {
      return 'Include letters or symbols, not only digits';
    }
    return null;
  }

  static String? confirmPassword(String? raw, String passwordValue) {
    final v = raw ?? '';
    final base = password(v);
    if (base != null) {
      return base;
    }
    if (v != passwordValue) {
      return 'Passwords do not match';
    }
    return null;
  }

  static String? address(String? raw) {
    final v = raw?.trim() ?? '';
    if (v.isEmpty) {
      return 'Address is required';
    }
    if (v.length < _addressMinLen) {
      return 'Address is too short';
    }
    if (v.length > _addressMaxLen) {
      return 'Address is too long';
    }
    return null;
  }
}
