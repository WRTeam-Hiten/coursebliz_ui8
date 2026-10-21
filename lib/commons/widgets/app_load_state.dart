// ────────────────────────────────────────────────────────────────
// AppLoadState
// Draws one of the four states of a page that loads data: the loader while
// it loads, AppErrorState (with retry) when loading failed, the empty state
// when the data has nothing to show, and the content otherwise. The screen
// keeps its data, its error flag and its load method; this widget only
// decides what to show.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_error_state.dart';
import 'package:foxora/commons/widgets/app_loader.dart';

/// Loading / error / empty / content switch for data of type [T].
class AppLoadState<T> extends StatelessWidget {
  /// Shows [builder] with [data] once it has arrived.
  const AppLoadState({
    required this.data,
    required this.builder,
    super.key,
    this.isLoading,
    this.hasError = false,
    this.onRetry,
    this.isEmpty,
    this.empty,
  });

  /// The loaded data; null while it loads (unless [isLoading] says otherwise).
  final T? data;

  /// Draws the content for the loaded data.
  final Widget Function(BuildContext context, T data) builder;

  /// Whether the data is loading; null means "while [data] is null".
  final bool? isLoading;

  /// Whether the last load failed. Wins over every other state.
  final bool hasError;

  /// Called by the error state's "Try Again".
  final VoidCallback? onRetry;

  /// Whether loaded data has nothing to show; null treats data as never
  /// empty.
  final bool Function(T data)? isEmpty;

  /// Shown when [isEmpty] is true (e.g. an AppEmptyState); null shows
  /// nothing.
  final Widget? empty;

  @override
  Widget build(BuildContext context) {
    if (hasError) return AppErrorState(onRetry: onRetry);
    final data = this.data;
    if ((isLoading ?? data == null) || data == null) return const AppLoader();
    if (isEmpty?.call(data) ?? false) {
      return empty ?? const SizedBox.shrink();
    }
    return builder(context, data);
  }
}
