import 'package:get/get.dart';

class InputValidator {
  InputValidator._();

  static String? validateEmpty(String textFieldValue) {
    if (textFieldValue.isEmpty) {
      return 'validateMessage_pleaseInputData'.tr;
    } else {
      return null;
    }
  }

  static String? validateIsNumber(String textFieldValue) {
    if (textFieldValue.isNotEmpty) {
      bool isMatch = RegExp(r'^[0-9]+$').hasMatch(textFieldValue);
      if (!isMatch) {
        return 'validateMessage_passwordFormat'.tr;
      }
    } else {
      return 'validateMessage_pleaseInputPassword';
    }
    return null;
  }

  static String? validateIsDecimal(String textFieldValue) {
    if (textFieldValue.isNotEmpty) {
      bool isMatch = RegExp(r'^[0-9\.]+$').hasMatch(textFieldValue);
      if (!isMatch) {
        return 'validateMessage_passwordFormat'.tr;
      }
    } else {
      return 'validateMessage_pleaseInputPassword';
    }
    return null;
  }

  static String? validateEmail(String textFieldValue) {
    if (textFieldValue.isNotEmpty) {
      bool isValid =
          RegExp(r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9-]+\.[a-zA-Z]+").hasMatch(textFieldValue);
      return !isValid ? 'validateMessage_emailInvalid'.tr : null;
    } else {
      return 'validateMessage_pleaseInputEmail'.tr;
    }
  }

  static String? validatePasswordPattern(String textFieldValue) {
    if (textFieldValue.isNotEmpty) {
      bool isMatch = RegExp(r'^[a-zA-Z0-9_\!@#$฿%^&*\.;]{6,}$').hasMatch(textFieldValue);
      return !isMatch ? 'validateMessage_passwordInvalidFormat'.tr : null;
    } else {
      return 'validateMessage_pleaseInputPassword'.tr;
    }
  }

  static String? validateConfirmPassword(String password, String confirmPassword) {
    if (confirmPassword.isNotEmpty) {
      bool isMatch = RegExp(r'^[a-zA-Z0-9_\!@#$฿%^&*\.;]{6,}$').hasMatch(confirmPassword);
      if (!isMatch) {
        return 'validateMessage_passwordFormat'.tr;
      } else {
        return password != confirmPassword ? 'validateMessage_passwordNotMatch'.tr : null;
      }
    } else {
      return 'validateMessage_pleaseInputPassword'.tr;
    }
  }

  static String? validateIdCard(String textFieldValue) {
    if (textFieldValue.isNotEmpty) {
      bool isValid = textFieldValue.replaceAll('-', '').length >= 13;
      return !isValid ? 'validateMessage_idCardInvalid'.tr : null;
    } else {
      return 'validateMessage_idCardInvalid'.tr;
    }
  }

  static String? validatePhoneNumber(String textFieldValue) {
    if (textFieldValue.isNotEmpty) {
      bool isValid = textFieldValue.length >= 9;
      return !isValid ? 'validateMessage_pleaseEnterValidPhone'.tr : null;
    } else {
      return 'validateMessage_pleaseEnterPhone'.tr;
    }
  }
}
