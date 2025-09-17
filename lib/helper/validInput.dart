import 'package:get/get.dart';

ValidInput(String val, int min, int max, String type) {
  if (type == "email") {
    if (!GetUtils.isEmail(val)) {
      return 'not valid email';
    }
  }

  
  if (type == "username") {
    if (!GetUtils.isUsername(val)) {
      return "not valid input";
    }
  }
  if (type == "password") {
    if (!GetUtils.isUsername(val)) {
      return "not valid input";
    }
  }

  
  if (val.isEmpty) {
    return "can't be Empty";
  }

  if (val.length < min) {
    return "can't be less than $min";
  }

  if (val.length > max) {
    return "can't be larger than $max";
  }
}

String? validPassword(String? value) {
  if (value == null || value.isEmpty) {
    return "Password can't be empty";
  }

  // Check password length
  if (value.length < 8 || value.length > 20) {
    return 'Password must be between 8 and 20 characters';
  }

  // Check if the password contains at least one uppercase letter
  if (!value.contains(RegExp(r'[A-Z]'))) {
    return 'The password field must contain at least one uppercase letter.';
  }

  // Check if the password contains at least one lowercase letter
  if (!value.contains(RegExp(r'[a-z]'))) {
    return 'The password field must contain at least one lowercase letter.';
  }

  // If the password meets all criteria, return null
  return null;
}
