// ────────────────────────────────────────────────────────────────
// PurchaseTimeFormatter
// How long ago a purchase was made, as its card shows it: "12 Min ago",
// "3 Days ago", "3 Weeks ago", "2 Months ago", "1 Year ago", in the app's
// language. Weeks, months and years are counted in whole 7, 30 and 365 days.
// ────────────────────────────────────────────────────────────────
import 'package:foxora/core/constants/app_strings.dart';
import 'package:get/get.dart';

abstract final class PurchaseTimeFormatter {
  static const int _hoursPerDay = 24;
  static const int _daysPerWeek = 7;
  static const int _daysPerMonth = 30;
  static const int _daysPerYear = 365;

  /// The time between [time] and [now] (the clock's now when null).
  static String relative(DateTime time, {DateTime? now}) {
    final elapsed = (now ?? DateTime.now()).difference(time);
    final days = elapsed.inDays;

    if (elapsed.inMinutes < 1) return AppStrings.purchaseHistoryTimeJustNow.tr;
    if (elapsed.inHours < 1) {
      return _count(
        elapsed.inMinutes,
        AppStrings.purchaseHistoryTimeMinutes,
        AppStrings.purchaseHistoryTimeMinutes,
      );
    }
    if (elapsed.inHours < _hoursPerDay) {
      return _count(
        elapsed.inHours,
        AppStrings.purchaseHistoryTimeHour,
        AppStrings.purchaseHistoryTimeHours,
      );
    }
    if (days < _daysPerWeek) {
      return _count(
        days,
        AppStrings.purchaseHistoryTimeDay,
        AppStrings.purchaseHistoryTimeDays,
      );
    }
    if (days < _daysPerMonth) {
      return _count(
        days ~/ _daysPerWeek,
        AppStrings.purchaseHistoryTimeWeek,
        AppStrings.purchaseHistoryTimeWeeks,
      );
    }
    if (days < _daysPerYear) {
      return _count(
        days ~/ _daysPerMonth,
        AppStrings.purchaseHistoryTimeMonth,
        AppStrings.purchaseHistoryTimeMonths,
      );
    }
    return _count(
      days ~/ _daysPerYear,
      AppStrings.purchaseHistoryTimeYear,
      AppStrings.purchaseHistoryTimeYears,
    );
  }

  static String _count(int count, String singular, String plural) =>
      (count == 1 ? singular : plural).trParams({'count': '$count'});
}
