class ValidationUtil {
  ValidationUtil._();

  static String? validateEmail(String textFieldValue) {
    if (textFieldValue.isNotEmpty) {
      bool isValid = RegExp(r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+").hasMatch(textFieldValue);
      return !isValid ? 'กรุณาตรวจความถูกต้องรูปแบบอีเมล์' : null;
    } else {
      return 'กรุณาระบุอีเมล์หรือเบอร์โทรศัพท์';
    }
  }

  static String? validatePasswordPattern(String textFieldValue) {
    if (textFieldValue.isNotEmpty) {
      bool isMatch = RegExp(r'^[a-zA-Z0-9_\!@#$฿%^&*\.;]{4,}$').hasMatch(textFieldValue);
      return !isMatch ? 'รูปแบบรหัสผ่านที่คุณกำหนดไม่ถูกต้อง' : null;
    } else {
      return 'กรุณาระบุรหัสผ่าน';
    }
  }

  static String? validateConfirmPassword(String password, String confirmPassword) {
    if (confirmPassword.isNotEmpty) {
      bool isMatch = RegExp(r'^[a-zA-Z0-9_\!@#$฿%^&*\.;]{6,}$').hasMatch(confirmPassword);
      if (!isMatch) {
        return 'รูปแบบรหัสผ่านที่คุณกำหนดไม่ถูกต้อง';
      } else {
        return password != confirmPassword ? 'กรุณาระบุใหม่อีกครั้ง' : null;
      }
    } else {
      return 'กรุณาระบุรหัสผ่าน';
    }
  }

  static String? validateIdCard(String textFieldValue) {
    if (textFieldValue.isNotEmpty) {
      bool isValid = textFieldValue.length >= 13;
      return !isValid ? 'กรุณาระบุเลขประจำตัวประชาชน' : null;
    } else {
      return 'กรุณาระบุเลขประจำตัวประชาชน';
    }
  }
}
