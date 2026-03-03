import 'package:intl/intl.dart';

class AppFormatters {
  AppFormatters._();

  static final AppFormatters instance = AppFormatters._();

  String formatDateToMMMDDYYYY(String dateTimeString) {
    final date = DateTime.parse(dateTimeString).toLocal();
    return DateFormat('MMM dd, yyyy').format(date);
  }

  String formatDateToMMDDYYWithTime(String dateTimeString) {
    final date = DateTime.parse(dateTimeString).toLocal();
    return DateFormat('M/d/yy, h:mm a').format(date).toUpperCase();
  }
  String formatDateToDec31(String dateTimeString) {
    final date = DateTime.parse(dateTimeString).toLocal();
    return DateFormat('MMM-dd').format(date);
  }

  String formatDateFromDateTime(DateTime date) {
    return DateFormat('yyyy-MM-dd').format(date);
  }
}