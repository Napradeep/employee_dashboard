class AppValidators {
  AppValidators._();

  static String? validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Email cannot be empty';
    }
    final emailRegex = RegExp(
      r'^[a-zA-Z0-9._%+\-]+@[a-zA-Z0-9.\-]+\.[a-zA-Z]{2,}$',
    );
    if (!emailRegex.hasMatch(value.trim())) {
      return 'Please enter a valid email address';
    }
    return null;
  }

  static String? validatePassword(String? value, {String? email}) {
    if (value == null || value.isEmpty) {
      return 'Password cannot be empty';
    }
    if (value.length < 8) {
      return 'Minimum 8 characters required';
    }
    if (value.contains(' ')) {
      return 'Password cannot contain spaces';
    }
    if (!RegExp(r'[A-Z]').hasMatch(value)) {
      return 'Require at least one uppercase letter (A-Z)';
    }
    if (!RegExp(r'[a-z]').hasMatch(value)) {
      return 'Require at least one lowercase letter (a-z)';
    }
    if (!RegExp(r'[0-9]').hasMatch(value)) {
      return 'Require at least one digit (0-9)';
    }
    if (!RegExp(r'[!@#\$%^&*(),.?":{}|<>\-_\+=;\[\]\\]').hasMatch(value)) {
      return 'Require at least one special character';
    }
    if (RegExp(r'(.)\1\1').hasMatch(value)) {
      return 'Cannot contain 3 repeated characters (e.g., "aaa")';
    }

    final commonPasswords = ['12345678', 'password', 'qwerty', '123456789'];
    if (commonPasswords.contains(value.toLowerCase())) {
      return 'Password is too common';
    }

    if (email != null && email.isNotEmpty) {
      final emailPrefix = email.split('@').first;
      if (value.toLowerCase() == email.toLowerCase() ||
          value.toLowerCase() == emailPrefix.toLowerCase()) {
        return 'Password cannot be same as email/username';
      }
    }

    return null;
  }

  static String? validateRequired(String? value, String fieldName) {
    if (value == null || value.trim().isEmpty) {
      return '$fieldName cannot be empty';
    }
    return null;
  }
}
