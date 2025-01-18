import 'package:easy_localization/easy_localization.dart';

class ValidatorManager {
  static final ValidatorManager _instance = ValidatorManager._internal();
  static ValidatorManager get instance => _instance;
  ValidatorManager._internal();
  factory ValidatorManager() {
    return _instance;
  }

  final RegularExpressions regExp = RegularExpressions();

  String? validateName(String value) {
    if (value.isEmpty) {
      return 'Please enter your name';
    }
    return null;
  }

  String? validateAddress(String value) {
    if (value.isEmpty) {
      return 'Please enter your address';
    }
    return null;
  }

  String? validateEmail(String value) {
    if (value.isEmpty) {
      return 'please_enter_your_email'.tr();
    }
    if (!regExp.emailRegex.hasMatch(value)) {
      return 'please_enter_a_valid_email'.tr();
    }
    return null;
  }

  String? validatePhone(String value) {
    if (value.isEmpty) {
      return 'Please enter your phone number';
    }
    if (!regExp.phoneRegex.hasMatch(value)) {
      return 'Please enter a valid 10-digit phone number';
    }
    return null;
  }

  String? validatePassword(String value) {
    // Define your password criteria
    const int minLength = 8;

    // Check for empty input
    if (value.isEmpty) {
      return 'please_enter_a_password'.tr();
    }

    // Check for minimum length
    if (value.length < minLength) {
      return 'password_must_be_at_least'.tr(args: ['$minLength']);
    }

    // // Check for uppercase letters
    // if (!regExp.upperCaseRegex.hasMatch(value)) {
    //   return 'Password must contain at least one uppercase letter';
    // }
    //
    // // Check for lowercase letters
    // if (!regExp.lowerCaseRegex.hasMatch(value)) {
    //   return 'Password must contain at least one lowercase letter';
    // }

    // Check for digits
    if (!regExp.digitRegex.hasMatch(value)) {
      return 'password_must_contain_at_least_one_digit'.tr();
    }

    // // Check for special characters
    // if (!regExp.specialCharRegex.hasMatch(value)) {
    //   return 'Password must contain at least one special character';
    // }

    // Password meets all criteria
    return null;
  }

  String? validateConfirmPassword(String value, String originalPassword) {
    // Check if the input is empty
    if (value.isEmpty) {
      return 'Please enter your password again';
    }

    // Check if the passwords match
    if (value != originalPassword) {
      return 'Passwords do not match';
    }

    // Passwords match
    return null;
  }

  String? validateCarNumber(String value) {
    if (value.isEmpty) {
      return 'Please enter your Car number';
    }
    if (value.length > 6) {
      return "Please enter 6-digit car number";
    }
    if (!regExp.digitRegex.hasMatch(value)) {
      return 'Please enter a valid 6-digit car number';
    }
    return null;
  }
}

class RegularExpressions {
  ///Email
  final RegExp emailRegex = RegExp(
    r'^[\w-\.]+@([\w-]*\.)+[\w-]{2,4}$',
    caseSensitive: false,
    multiLine: false,
  );

  ///Phone
  final RegExp phoneRegex = RegExp(r'^\d{10}$');

  ///Password
  final RegExp upperCaseRegex = RegExp(r'[A-Z]');
  final RegExp lowerCaseRegex = RegExp(r'[a-z]');
  final RegExp digitRegex = RegExp(r'[0-9]');
  final RegExp specialCharRegex = RegExp(r'[!@#$%^&*(),.?":{}|<>]');
}
