// ────────────────────────────────────────────────────────────────
// HomeTabStack
// The bottom-bar tabs' bodies, one on top of the other, with the selected one
// showing. A tab is built the first time it is selected and kept from then on,
// so going back to it finds it as it was left (the scroll position, the text
// typed in Explore's search, the My Learning tab picked); a tab never opened
// costs nothing.
//
// Picking another tab swaps them at once: the old tab is gone in that frame, so
// none of it is seen while the new one comes in. What moves is the new tab's
// own entrance. Each time a tab is shown again it tells what is inside it (see
// AppTabArrival), so the entrances that played when a tab's page was built play
// again.
//
// A tab that is put away is not drawn, takes no touches or focus and its
// animations pause. Each tab has its own primary scroll controller, for its
// whole life, so the tabs' lists do not all attach to one and none loses its
// place when another tab is selected.
// Local state: the tabs opened so far, each with a count of the
// times it has been shown again.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import 'package:foxora/commons/widgets/app_tab_arrival.dart';
import 'package:foxora/core/routes/home_nav_tab.dart';

class HomeTabStack extends StatefulWidget {
  const HomeTabStack({
    required this.selected,
    required this.scrollControllers,
    required this.tabBuilder,
    super.key,
  });

  final HomeNavTab selected;

  // The primary scroll controller of each tab.
  final Map<HomeNavTab, ScrollController> scrollControllers;

  // The body of a tab; asked for only once the tab has been selected.
  final Widget Function(HomeNavTab tab) tabBuilder;

  @override
  State<HomeTabStack> createState() => _HomeTabStackState();
}

class _HomeTabStackState extends State<HomeTabStack> {
  // The tabs that have been selected, in the order they were; each with the
  // count of the times it has been shown again.
  final Map<HomeNavTab, ValueNotifier<int>> _opened = {};

  @override
  void initState() {
    super.initState();
    _open(widget.selected);
  }

  void _open(HomeNavTab tab) =>
      _opened.putIfAbsent(tab, () => ValueNotifier<int>(0));

  @override
  void didUpdateWidget(HomeTabStack oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.selected == oldWidget.selected) return;

    _open(widget.selected);
    // Before the tab is built, so a tab opened for the first time takes this
    // count as its start and plays its entrance once.
    _opened[widget.selected]!.value++;
  }

  @override
  void dispose() {
    for (final arrivals in _opened.values) {
      arrivals.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Every opened tab keeps its place in the list (and so its state); the
    // keys hold it if another tab is opened before it.
    return Stack(
      fit: StackFit.expand,
      children: [
        for (final MapEntry(key: tab, value: arrivals) in _opened.entries)
          _TabLayer(
            key: ValueKey(tab),
            selected: tab == widget.selected,
            arrivals: arrivals,
            scrollController: widget.scrollControllers[tab]!,
            child: widget.tabBuilder(tab),
          ),
      ],
    );
  }
}

// One tab in the stack. A tab that is not selected is put away.
class _TabLayer extends StatelessWidget {
  const _TabLayer({
    required this.selected,
    required this.arrivals,
    required this.scrollController,
    required this.child,
    super.key,
  });

  final bool selected;
  final ValueListenable<int> arrivals;
  final ScrollController scrollController;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Offstage(
      offstage: !selected,
      child: TickerMode(
        enabled: selected,
        child: ExcludeFocus(
          excluding: !selected,
          child: PrimaryScrollController(
            controller: scrollController,
            child: AppTabArrival(arrivals: arrivals, child: child),
          ),
        ),
      ),
    );
  }
}
