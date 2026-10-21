// ────────────────────────────────────────────────────────────────
// AppTabArrival
// Tells what sits in a kept-alive tab that the tab has come back into view.
// The bottom-bar tabs stay built once they have been opened, so an entrance
// that plays "when the page is built" (the sections rising into place, the
// category icons dropping) would otherwise play once and never again. A tab
// bumps its `arrivals` each time it is shown again, and the pieces that
// replay mix in AppTabArrivalListener to hear it.
//
// A piece built after the bump (the tab's first showing builds it then) takes
// that count as its start, so it plays once, from being built, not twice.
// Outside a tab there is no AppTabArrival and nothing listens.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

/// Tells the widgets inside a kept tab that the tab is shown again.
class AppTabArrival extends InheritedWidget {
  /// Notifies its descendants through [arrivals].
  const AppTabArrival({
    required this.arrivals,
    required super.child,
    super.key,
  });

  /// Ticks each time the tab is shown again.
  final ValueListenable<int> arrivals;

  static ValueListenable<int>? maybeOf(BuildContext context) =>
      context.getInheritedWidgetOfExactType<AppTabArrival>()?.arrivals;

  // The count is one object for the tab's life, so nothing is told when it
  // moves; each listener subscribes to it itself.
  @override
  bool updateShouldNotify(AppTabArrival oldWidget) =>
      arrivals != oldWidget.arrivals;
}

// Calls [onTabArrival] each time the tab around the widget is shown again.
mixin AppTabArrivalListener<T extends StatefulWidget> on State<T> {
  ValueListenable<int>? _arrivals;

  void onTabArrival();

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final arrivals = AppTabArrival.maybeOf(context);
    if (arrivals == _arrivals) return;
    _arrivals?.removeListener(onTabArrival);
    _arrivals = arrivals?..addListener(onTabArrival);
  }

  @override
  void dispose() {
    _arrivals?.removeListener(onTabArrival);
    super.dispose();
  }
}
