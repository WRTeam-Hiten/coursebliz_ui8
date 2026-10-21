// ────────────────────────────────────────────────────────────────
// AssignmentsQuizzesFormatter
// The Assignments & Quizzes screen's values as text, in the app's language: a
// file size ("1.5 MB"), a due date as numbers ("24/10/2026") and a due date in
// words ("24th October 2026", with the month's translated name).
// ────────────────────────────────────────────────────────────────
import 'package:foxora/core/constants/app_strings.dart';
import 'package:get/get.dart';

abstract final class AssignmentsQuizzesFormatter {
  static const int _bytesPerKb = 1024;
  static const int _bytesPerMb = _bytesPerKb * _bytesPerKb;
  static const int _teensStart = 11;
  static const int _teensEnd = 13;
  static const int _ten = 10;
  static const int _twoDigits = 2;

  static const List<String> _months = [
    AppStrings.monthJanuary,
    AppStrings.monthFebruary,
    AppStrings.monthMarch,
    AppStrings.monthApril,
    AppStrings.monthMay,
    AppStrings.monthJune,
    AppStrings.monthJuly,
    AppStrings.monthAugust,
    AppStrings.monthSeptember,
    AppStrings.monthOctober,
    AppStrings.monthNovember,
    AppStrings.monthDecember,
  ];

  /// [bytes] in whole kb under a megabyte, else in MB with one decimal (a
  /// trailing ".0" dropped).
  static String fileSize(int bytes) {
    if (bytes < _bytesPerMb) {
      return AppStrings.fileSizeKb.trParams({
        'size': '${(bytes / _bytesPerKb).round()}',
      });
    }
    final megabytes = (bytes / _bytesPerMb).toStringAsFixed(1);
    return AppStrings.fileSizeMb.trParams({
      'size': megabytes.endsWith('.0')
          ? megabytes.substring(0, megabytes.length - 2)
          : megabytes,
    });
  }

  /// [date] as day/month/year with a two-digit day and month: "03/11/2026".
  static String numericDate(DateTime date) => AppStrings.dateNumeric.trParams({
    'day': _padded(date.day),
    'month': _padded(date.month),
    'year': '${date.year}',
  });

  /// [date] in words: "3rd November 2026".
  static String longDate(DateTime date) {
    final day = date.day;
    final key = day >= _teensStart && day <= _teensEnd
        ? AppStrings.dateLongTh
        : switch (day % _ten) {
            1 => AppStrings.dateLongSt,
            2 => AppStrings.dateLongNd,
            3 => AppStrings.dateLongRd,
            _ => AppStrings.dateLongTh,
          };
    return key.trParams({
      'day': '$day',
      'month': _months[date.month - 1].tr,
      'year': '${date.year}',
    });
  }

  static String _padded(int value) => '$value'.padLeft(_twoDigits, '0');
}
