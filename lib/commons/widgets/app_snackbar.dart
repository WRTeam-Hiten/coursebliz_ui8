// ────────────────────────────────────────────────────────────────
// AppSnackbar
// The app's one way to show a short message at the bottom of the screen. It
// goes through the app's root ScaffoldMessenger (its key is given to
// GetMaterialApp), so it can be called from anywhere, without a context, and
// a new message replaces the one showing.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/core/constants/app_strings.dart';
import 'package:get/get.dart';

/// Shows short messages at the bottom of the screen from anywhere.
abstract final class AppSnackbar {
  /// The root messenger's key; pass it to `GetMaterialApp.scaffoldMessengerKey`.
  static final GlobalKey<ScaffoldMessengerState> messengerKey =
      GlobalKey<ScaffoldMessengerState>();

  /// Shows [message] (already translated), replacing any message on screen.
  static void show(String message) {
    messengerKey.currentState
      ?..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  /// Says that the tapped action is not connected in this demo.
  static void showDemo() => show(AppStrings.demoActionMessage.tr);
}
