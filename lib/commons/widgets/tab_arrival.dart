// ────────────────────────────────────────────────────────────────
// TabArrival
// Tells what sits in a kept-alive tab that the tab has come back into view.
// The bottom-bar tabs stay built once they have been opened, so an entrance
// that plays "when the page is built" (the sections rising into place, the
// category icons dropping) would otherwise play once and never again. A tab
// bumps its `arrivals` each time it is shown again, and the pieces that
// replay mix in TabArrivalListener to hear it.
//
// A piece built after the bump (the tab's first showing builds it then) takes
// that count as its start, so it plays once, from being built, not twice.
// Outside a tab there is no TabArrival and nothing listens.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

class TabArrival extends InheritedWidget {
  const TabArrival({super.key, required this.arrivals, required super.child});

  final ValueListenable<int> arrivals;

  static ValueListenable<int>? maybeOf(BuildContext context) =>
      context.getInheritedWidgetOfExactType<TabArrival>()?.arrivals;

  // The count is one object for the tab's life, so nothing is told when it
  // moves; each listener subscribes to it itself.
  @override
  bool updateShouldNotify(TabArrival oldWidget) =>
      arrivals != oldWidget.arrivals;
}

// Calls [onTabArrival] each time the tab around the widget is shown again.
mixin TabArrivalListener<T extends StatefulWidget> on State<T> {
  ValueListenable<int>? _arrivals;

  void onTabArrival();

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final arrivals = TabArrival.maybeOf(context);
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
