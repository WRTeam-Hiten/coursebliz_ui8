// ────────────────────────────────────────────────────────────────
// ResourcesFormatter
// The Resources screen's numbers as text, in the app's language: a file size
// ("18 kb", "1.5 MB") and a chapter's ordinal ("1st", "3rd").
// ────────────────────────────────────────────────────────────────
import 'package:foxora/core/constants/app_strings.dart';
import 'package:get/get.dart';

abstract final class ResourcesFormatter {
  static const int _bytesPerKb = 1024;
  static const int _bytesPerMb = _bytesPerKb * _bytesPerKb;
  static const int _teensStart = 11;
  static const int _teensEnd = 13;
  static const int _hundred = 100;
  static const int _ten = 10;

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

  /// [number] as an ordinal: "1st", "2nd", "3rd", "4th", "11th", "21st".
  static String ordinal(int number) {
    final lastTwo = number % _hundred;
    final key = lastTwo >= _teensStart && lastTwo <= _teensEnd
        ? AppStrings.ordinalTh
        : switch (number % _ten) {
            1 => AppStrings.ordinalSt,
            2 => AppStrings.ordinalNd,
            3 => AppStrings.ordinalRd,
            _ => AppStrings.ordinalTh,
          };
    return key.trParams({'number': '$number'});
  }
}
