// ────────────────────────────────────────────────────────────────
// CheckoutSlideToPay
// Figma's "Pay Now" slider: a pill track holding a dark round indicator and
// a centered label. Dragging the indicator to the far end confirms; letting
// go short of CheckoutConstants.slideCompleteThreshold springs it back.
//
// There is no payment flow behind it yet, so after confirming it calls
// `onCompleted`, waits a beat and slides back to the start. Screen-reader
// users get a plain tap action instead of a drag.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/assets_constants.dart';
import '../../../core/constants/label_keys.dart';
import '../../../core/constants/theme_constants.dart';
import '../../home/widgets/home_svg_icon.dart';
import '../constants/checkout_constants.dart';

class CheckoutSlideToPay extends StatefulWidget {
  const CheckoutSlideToPay({super.key, this.onCompleted});

  final VoidCallback? onCompleted;

  @override
  State<CheckoutSlideToPay> createState() => _CheckoutSlideToPayState();
}

class _CheckoutSlideToPayState extends State<CheckoutSlideToPay>
    with SingleTickerProviderStateMixin {
  // 0 = indicator at the start of the track, 1 = at the far end. Dragging
  // sets it directly; settling animates it.
  late final AnimationController _progress = AnimationController(
    vsync: this,
    duration: CheckoutConstants.slideSettleDuration,
  );

  // True from the moment the slide is confirmed until it is back at the
  // start, so a second drag or tap cannot fight the settle animation.
  bool _isCompleting = false;

  @override
  void dispose() {
    _progress.dispose();
    super.dispose();
  }

  void _onDragUpdate(DragUpdateDetails details, double maxExtent) {
    if (_isCompleting) return;
    final delta = details.primaryDelta! / maxExtent;
    // The end of the track is on the left in right-to-left layouts.
    _progress.value += Directionality.of(context) == TextDirection.rtl
        ? -delta
        : delta;
  }

  void _onDragEnd() {
    if (_isCompleting) return;
    if (_progress.value >= CheckoutConstants.slideCompleteThreshold) {
      _complete();
    } else {
      _progress.animateBack(0);
    }
  }

  Future<void> _complete() async {
    if (_isCompleting) return;
    _isCompleting = true;
    await _progress.animateTo(1);
    widget.onCompleted?.call();
    await Future<void>.delayed(CheckoutConstants.slideResetDelay);
    if (!mounted) return;
    await _progress.animateBack(0);
    _isCompleting = false;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    // The 1px outline is drawn inside the 8 padding, as Figma's stroke is,
    // so the slider is 40 + 2 x 8 = 56 tall.
    return Semantics(
      button: true,
      label: LabelKeys.checkoutPayNow.tr,
      onTap: _complete,
      excludeSemantics: true,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: colorScheme.surfaceContainerLow,
          borderRadius: BorderRadius.circular(ThemeConstants.radiusPill),
          border: Border.all(color: colorScheme.surfaceDim),
        ),
        child: Padding(
          padding: const EdgeInsetsDirectional.all(ThemeConstants.spacing8),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final maxExtent =
                  constraints.maxWidth - CheckoutConstants.slideIndicatorSize;

              return SizedBox(
                height: CheckoutConstants.slideIndicatorSize,
                child: AnimatedBuilder(
                  animation: _progress,
                  builder: (context, child) => Stack(
                    children: [
                      // Figma's label box ends one indicator width short of
                      // the slider's end, which puts the text slightly
                      // off-center. It fades out as the indicator covers it.
                      Positioned.fill(
                        child: Padding(
                          padding: const EdgeInsetsDirectional.only(
                            start:
                                CheckoutConstants.slideIndicatorSize +
                                ThemeConstants.spacing12,
                            end: CheckoutConstants.slideIndicatorSize,
                          ),
                          child: Opacity(
                            opacity: 1 - _progress.value,
                            child: Center(
                              child: Text(
                                LabelKeys.checkoutPayNow.tr,
                                style: theme.textTheme.labelLarge?.copyWith(
                                  color: colorScheme.onSurface,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      PositionedDirectional(
                        start: _progress.value * maxExtent,
                        child: child!,
                      ),
                    ],
                  ),
                  child: GestureDetector(
                    onHorizontalDragUpdate: (details) =>
                        _onDragUpdate(details, maxExtent),
                    onHorizontalDragEnd: (_) => _onDragEnd(),
                    onHorizontalDragCancel: _onDragEnd,
                    child: HomeSvgIcon(
                      AssetsConstants.checkoutSlideIndicator,
                      size: CheckoutConstants.slideIndicatorSize,
                      // The circle follows onSurface, which is near-white in
                      // dark mode, and the arrow's light tint (onPrimary)
                      // would vanish on it, so there the arrow takes the
                      // page black instead.
                      recolor: theme.brightness == Brightness.dark
                          ? {AppColorsDefault.primary90: colorScheme.surface}
                          : null,
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
