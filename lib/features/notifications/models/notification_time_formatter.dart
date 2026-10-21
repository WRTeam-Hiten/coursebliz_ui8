// ────────────────────────────────────────────────────────────────
// NotificationTimeFormatter
// How long ago a notification arrived, as its card shows it: "Just Now",
// "8 Min Ago", "3 Hours Ago", "Yesterday", "4 Days Ago", in the app's
// language.
// ────────────────────────────────────────────────────────────────
import 'package:foxora/core/constants/app_strings.dart';
import 'package:get/get.dart';

abstract final class NotificationTimeFormatter {
  static const int _hoursPerDay = 24;
  static const int _yesterdayHours = 2 * _hoursPerDay;

  /// The time between [time] and [now] (the clock's now when null).
  static String relative(DateTime time, {DateTime? now}) {
    final elapsed = (now ?? DateTime.now()).difference(time);
    final minutes = elapsed.inMinutes;
    final hours = elapsed.inHours;

    if (minutes < 1) return AppStrings.notificationsTimeJustNow.tr;
    if (hours < 1) {
      return AppStrings.notificationsTimeMinutes.trParams({
        'count': '$minutes',
      });
    }
    if (hours < _hoursPerDay) {
      return (hours == 1
              ? AppStrings.notificationsTimeHour
              : AppStrings.notificationsTimeHours)
          .trParams({'count': '$hours'});
    }
    if (hours < _yesterdayHours) {
      return AppStrings.notificationsTimeYesterday.tr;
    }
    return AppStrings.notificationsTimeDays.trParams({
      'count': '${elapsed.inDays}',
    });
  }
}
