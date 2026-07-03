import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class DateUtils {
  static String formatDateTime(DateTime dt) =>
      DateFormat('yyyy-MM-dd – HH:mm').format(dt);

  static String formatDate(DateTime dt) => DateFormat('yyyy-MM-dd').format(dt);

  static String formatTime(TimeOfDay tod) =>
      '${tod.hour.toString().padLeft(2, '0')}:${tod.minute.toString().padLeft(2, '0')}';

  static DateTime combine(DateTime date, TimeOfDay time) =>
      DateTime(date.year, date.month, date.day, time.hour, time.minute);
}
