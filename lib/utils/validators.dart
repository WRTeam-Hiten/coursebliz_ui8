// ────────────────────────────────────────────────────────────────
// Validators
// Form field validators. Each returns a translated error message, or null when
// the value is valid, so it can be passed straight to a FormField's
// `validator`.
// ────────────────────────────────────────────────────────────────
import 'package:foxora/core/constants/app_strings.dart';
import 'package:get/get.dart';

abstract final class Validators {
  static const int passwordMinLength = 8;

  // Something@something.tld, with no spaces.
  static final RegExp _emailPattern = RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$');

  static String? required(String? value) =>
      (value == null || value.trim().isEmpty)
      ? AppStrings.validationRequired.tr
      : null;

  static String? email(String? value) {
    final missing = required(value);
    if (missing != null) return missing;
    return _emailPattern.hasMatch(value!.trim())
        ? null
        : AppStrings.validationEmailInvalid.tr;
  }

  static String? password(String? value) {
    final missing = required(value);
    if (missing != null) return missing;
    return value!.length < passwordMinLength
        ? AppStrings.validationPasswordTooShort.trParams({
            'count': '$passwordMinLength',
          })
        : null;
  }

  /// Checks that [value] repeats [password].
  static String? confirmPassword(String? value, String password) {
    final missing = required(value);
    if (missing != null) return missing;
    return value == password
        ? null
        : AppStrings.validationPasswordsDoNotMatch.tr;
  }
}
