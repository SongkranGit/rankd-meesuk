class ThaiIdValidator {
  ThaiIdValidator._();

  static String? validate({required String idCardNumber}) {
    return checkIdCardNumberFormat(idCardNumber);
  }

  static String? checkIdCardNumberFormat(String idCardNumber) {
    String pattern = r'/^[0-9]\d*$/';
    RegExp regExp = RegExp(pattern);
    if (!regExp.hasMatch(idCardNumber) && idCardNumber.length == 13) {
      return idCardCheckPattern(idCardNumber);
    } else {
      return "กรุณากรอกเลขบัตรประชาชนให้ถูกต้อง\nและครบ 13 หลัก";
    }
  }

  static String? idCardCheckPattern(String idCardNumber) {
    List<String> charList = idCardNumber.split('');
    List<int> digitList = charList.map((e) => int.parse(e)).toList();
    int sum = 0;
    for (var i = 0; i < digitList.length - 1; i++) {
      sum += (digitList[i] * (13 - i));
    }
    var checkDigit = (11 - (sum % 11)) % 10;
    if (checkDigit != digitList[12]) {
      return "หมายเลขบัตรไม่ถูกต้อง";
    }
    return null;
  }
}
