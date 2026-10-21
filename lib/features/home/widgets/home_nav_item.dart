// ────────────────────────────────────────────────────────────────
// HomeNavItem
// One tab of the bottom navigation bar (and of its side rail on a short
// screen): a stroke-only icon on a pill, with its label below. The icon is
// tinted by the item (brand when selected, on-surface otherwise), so a tab
// needs no second asset for its other state.
//
// The items stay in the bar as the tabs change, so an item that has its
// selection changed animates: the selected tab's pill grows in from the middle
// on a spring, its icon pops past full size and settles while its tint fades
// to the brand color, and the tab it leaves fades out. An item that is built
// selected (the bar appearing, or the app opening on that tab) plays the same
// arrival. A phone set to reduce motion shows the selection at once.
// Local state: the pill's width and fade and the icon's pop springs.
// ────────────────────────────────────────────────────────────────
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_icon.dart';
import 'package:foxora/core/constants/spring_constants.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/features/home/constants/home_constants.dart';
import 'package:foxora/features/home/models/home_nav_entry.dart';
import 'package:foxora/utils/spring_animation.dart';
import 'package:get/get.dart';

class HomeNavItem extends StatefulWidget {
  const HomeNavItem({
    required this.tab,
    required this.isSelected,
    required this.onTap,
    super.key,
  });

  final HomeNavEntry tab;
  final bool isSelected;

  // Picks this tab; the item does nothing when it is the selected one.
  final VoidCallback onTap;

  @override
  State<HomeNavItem> createState() => _HomeNavItemState();
}

class _HomeNavItemState extends State<HomeNavItem>
    with TickerProviderStateMixin {
  // How wide the pill is, as a share of its full width. Unbounded: the spring
  // takes it a little past full width before it settles.
  late final AnimationController _pill = AnimationController.unbounded(
    vsync: this,
    value: _selectedValue(HomeConstants.navPillStartScale),
  );

  // The pill's opacity and the icon's tint: 0 for a tab at rest, 1 selected.
  late final AnimationController _fade = AnimationController.unbounded(
    vsync: this,
    value: _selectedValue(0),
  );

  // The icon's size as a share of its own. Unbounded: it pops past 1.
  late final AnimationController _pop = AnimationController.unbounded(
    vsync: this,
    value: 1,
  );

  bool _started = false;

  // [unselected] for a tab at rest, 1 for the selected one.
  double _selectedValue(double unselected) =>
      widget.isSelected ? 1 : unselected;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // The first build of the selected tab plays its arrival; the dependency
    // on MediaQuery is read here, as initState cannot read it.
    if (_started) return;
    _started = true;
    if (widget.isSelected && !MediaQuery.disableAnimationsOf(context)) {
      // It arrives selected, so its pill and tint start from nothing.
      _fade.value = 0;
      _select();
    }
  }

  @override
  void didUpdateWidget(HomeNavItem oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isSelected == oldWidget.isSelected) return;
    if (MediaQuery.disableAnimationsOf(context)) {
      _pill.value = _selectedValue(HomeConstants.navPillStartScale);
      _fade.value = _selectedValue(0);
      _pop.value = 1;
    } else if (widget.isSelected) {
      _select();
    } else {
      unawaited(
        _pill.springTo(
          HomeConstants.navPillStartScale,
          SpringConstants.spatialDefault,
        ),
      );
      unawaited(_fade.springTo(0, SpringConstants.effectsFast));
    }
  }

  // The pill grows in from its start width, the icon pops from small, kicked.
  void _select() {
    unawaited(
      _pill.springTo(
        1,
        SpringConstants.spatialDefault,
        from: HomeConstants.navPillStartScale,
        velocity: 0,
      ),
    );
    unawaited(_fade.springTo(1, SpringConstants.effectsFast));
    unawaited(
      _pop.springTo(
        1,
        SpringConstants.celebration,
        from: HomeConstants.navIconStartScale,
        velocity: HomeConstants.navIconPopKick,
      ),
    );
  }

  @override
  void dispose() {
    _pill.dispose();
    _fade.dispose();
    _pop.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    // Tapping the tab you are on does nothing.
    final onTap = widget.isSelected ? null : widget.onTap;

    // The whole item (label included) takes the tap; the ripple is the pill's.
    // min: the bar is offered the Scaffold's whole height, which a default
    // (max) Column would fill.
    return Semantics(
      button: true,
      selected: widget.isSelected,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: AppSpacing.s1,
          children: [
            // The pill fills its share of the row up to Figma's 77.5.
            ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: HomeConstants.navPillWidth,
              ),
              child: SizedBox(
                width: double.infinity,
                child: Stack(
                  children: [
                    // The selected tab's fill, drawn under the ripple so it can
                    // grow and fade without taking the ripple with it.
                    Positioned.fill(
                      child: AnimatedBuilder(
                        animation: Listenable.merge([_pill, _fade]),
                        builder: (context, child) => Opacity(
                          opacity: _fade.value.clamp(0.0, 1.0),
                          child: Transform.scale(
                            scaleX: _pill.value,
                            scaleY: 1,
                            child: child,
                          ),
                        ),
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            color: colorScheme.primaryContainer,
                            borderRadius: BorderRadius.circular(
                              HomeConstants.navPillRadius,
                            ),
                          ),
                        ),
                      ),
                    ),
                    Material(
                      type: MaterialType.transparency,
                      borderRadius: BorderRadius.circular(
                        HomeConstants.navPillRadius,
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: InkWell(
                        onTap: onTap,
                        child: Padding(
                          padding: const EdgeInsetsDirectional.symmetric(
                            horizontal: AppSpacing.s4,
                            vertical: AppSpacing.s2,
                          ),
                          child: Center(
                            child: AnimatedBuilder(
                              animation: Listenable.merge([_fade, _pop]),
                              builder: (context, _) => Transform.scale(
                                scale: _pop.value,
                                child: AppIcon(
                                  widget.tab.icon,
                                  size: AppIconSize.s24,
                                  color: Color.lerp(
                                    colorScheme.onSurface,
                                    colorScheme.primary,
                                    _fade.value.clamp(0.0, 1.0),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // Figma keeps each label on one line under its pill; the rail's
            // pill is narrower than "My Learning", so a label is scaled to its
            // tab rather than wrapped under the next one.
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                widget.tab.label.tr,
                style: Theme.of(
                  context,
                ).textTheme.labelSmall?.copyWith(color: colorScheme.onSurface),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
