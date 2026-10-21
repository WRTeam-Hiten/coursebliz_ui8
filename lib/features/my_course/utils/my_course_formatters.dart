// ────────────────────────────────────────────────────────────────
// MyCourseFormatters
// How My Course writes its times: lecture lengths and the player's position
// as a clock ("00:42:18"), a chat group's time of day ("12:20 PM", in the
// app's locale) and a chat day's divider ("Today", "Yesterday",
// "2 Days Ago").
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/core/constants/app_strings.dart';
import 'package:get/get.dart';

abstract final class MyCourseFormatters {
  static const int _clockDigits = 2;

  /// [duration] as hours, minutes and seconds, two digits each ("01:20:13").
  static String clock(Duration duration) {
    String twoDigits(int value) => value.toString().padLeft(_clockDigits, '0');
    final hours = duration.inHours;
    final minutes = duration.inMinutes.remainder(Duration.minutesPerHour);
    final seconds = duration.inSeconds.remainder(Duration.secondsPerMinute);
    return '${twoDigits(hours)}:${twoDigits(minutes)}:${twoDigits(seconds)}';
  }

  /// [time]'s time of day, written the way the app's locale writes it
  /// ("12:20 PM" in English).
  static String timeOfDay(BuildContext context, DateTime time) =>
      MaterialLocalizations.of(
        context,
      ).formatTimeOfDay(TimeOfDay.fromDateTime(time));

  /// Whether [day] falls on the same calendar day as [now].
  static bool isToday(DateTime day, DateTime now) =>
      DateUtils.isSameDay(day, now);

  /// The divider over a chat day: "Today", "Yesterday" or "N Days Ago",
  /// counted in calendar days back from [now].
  static String dayLabel(DateTime day, DateTime now) {
    final daysAgo = DateUtils.dateOnly(
      now,
    ).difference(DateUtils.dateOnly(day)).inDays;
    return switch (daysAgo) {
      <= 0 => AppStrings.myCourseToday.tr,
      1 => AppStrings.myCourseYesterday.tr,
      _ => AppStrings.myCourseDaysAgo.trParams({'count': '$daysAgo'}),
    };
  }
}
