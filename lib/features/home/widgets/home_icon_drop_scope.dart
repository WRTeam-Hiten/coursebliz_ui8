// ────────────────────────────────────────────────────────────────
// HomeIconDropScope
// Hands HomeIconDropHost's clock (seconds into the category icons' drop) to
// the HomeIconDrop icons below it.
// Local state: none.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

class HomeIconDropScope extends InheritedWidget {
  const HomeIconDropScope({
    required this.elapsed,
    required super.child,
    super.key,
  });

  /// Seconds into the drop; see HomeIconDropHost.
  final ValueListenable<double> elapsed;

  /// The clock of the nearest host, or null when there is none.
  static ValueListenable<double>? maybeOf(BuildContext context) =>
      context.getInheritedWidgetOfExactType<HomeIconDropScope>()?.elapsed;

  // The clock is one object for the host's life, so nothing is told when it
  // moves; each icon listens to it itself.
  @override
  bool updateShouldNotify(HomeIconDropScope oldWidget) =>
      elapsed != oldWidget.elapsed;
}
