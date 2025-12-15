import 'package:rankdmeesuk/app/shared/utils/datetime/buddhist_calendar_formatter.dart';
import 'package:intl/intl.dart';

class DateTimeUtil {
  DateTimeUtil._();

  static String convertStringDateToThaiFormat(String? date) {
    if (date != null) {
      DateTime dateTime = DateTime.parse(date);
      var formatter = DateFormat.yMMMMd().add_Hm();
      var dateInBuddhistCalendarFormat = formatter.formatInBuddhistCalendarThai(dateTime);
      return dateInBuddhistCalendarFormat;
    }
    return "";
  }
}
