// ────────────────────────────────────────────────────────────────
// CheckoutSlideToPay
// Figma's "Pay Now" slider: a pill track holding a dark round indicator and
// a centered label. Dragging the indicator to the far end confirms; letting
// go short of CheckoutConstants.slideCompleteThreshold springs it back.
//
// The indicator moves on a spring: let go short of the end and it returns
// carrying the speed the finger had, and it goes a little past either end
// before it settles. Confirming fills the track behind it with the brand color
// as it goes, "Pay Now" gives way to "Paid", and the arrow turns into a check.
//
// There is no payment flow behind it yet, so after confirming it calls
// `onCompleted`, waits a beat and slides back to the start. Screen-reader
// users get a plain tap action instead of a drag. A phone set to reduce motion
// has the indicator follow the finger and jump to where it is going.
// ────────────────────────────────────────────────────────────────
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../commons/utils/spring_animation.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/assets_constants.dart';
import '../../../core/constants/label_keys.dart';
import '../../../core/constants/spring_constants.dart';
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
    with TickerProviderStateMixin {
  // 0 = indicator at the start of the track, 1 = at the far end. Dragging
  // sets it directly; settling runs it on a spring, which is why it is
  // unbounded: the spring takes it a little past either end.
  late final AnimationController _progress = AnimationController.unbounded(
    vsync: this,
  );

  // How far the arrow has turned into a check, 0 to 1.
  late final AnimationController _paid = AnimationController.unbounded(
    vsync: this,
  );

  // True from the moment the slide is confirmed until it is back at the
  // start, so a second drag or tap cannot fight the settle animation.
  bool _isCompleting = false;

  @override
  void dispose() {
    _progress.dispose();
    _paid.dispose();
    super.dispose();
  }

  // The end of the track is on the left in right-to-left layouts.
  double _towardsEnd(double delta) =>
      Directionality.of(context) == TextDirection.rtl ? -delta : delta;

  void _onDragStart(DragStartDetails details) {
    if (!_isCompleting) _progress.stop();
  }

  void _onDragUpdate(DragUpdateDetails details, double maxExtent) {
    if (_isCompleting) return;
    _progress.value =
        (_progress.value + _towardsEnd(details.primaryDelta! / maxExtent))
            .clamp(0.0, 1.0);
  }

  // [velocity] is in track lengths a second, towards the end.
  void _onDragEnd(double velocity) {
    if (_isCompleting) return;
    if (_progress.value >= CheckoutConstants.slideCompleteThreshold) {
      _complete(velocity: velocity);
    } else {
      _moveTo(0, velocity: velocity);
    }
  }

  // Moves the indicator to [end] on a spring that starts at [velocity].
  Future<void> _moveTo(double end, {double velocity = 0}) {
    if (MediaQuery.disableAnimationsOf(context)) {
      _progress.value = end;
      return Future<void>.value();
    }

    return _progress.springTo(
      end,
      SpringConstants.spatialFast,
      velocity: velocity,
    );
  }

  void _setPaid(double end) {
    if (MediaQuery.disableAnimationsOf(context)) {
      _paid.value = end;
    } else {
      _paid.springTo(end, SpringConstants.effectsDefault);
    }
  }

  Future<void> _complete({double velocity = 0}) async {
    if (_isCompleting) return;
    _isCompleting = true;
    _setPaid(1);
    await _moveTo(1, velocity: velocity);
    widget.onCompleted?.call();
    await Future<void>.delayed(CheckoutConstants.slideResetDelay);
    if (!mounted) return;
    _setPaid(0);
    await _moveTo(0);
    _isCompleting = false;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    // The circle follows onSurface, which is near-white in dark mode, and the
    // arrow's light tint (onPrimary) would vanish on it, so there the arrow and
    // the check that replaces it take the page black instead.
    final onIndicator = theme.brightness == Brightness.dark
        ? colorScheme.surface
        : colorScheme.onPrimary;

    // The 1px outline is drawn inside the 8 padding, as Figma's stroke is,
    // so the slider is 40 + 2 x 8 = 56 tall. The fill reaches the outline.
    const fillInset = ThemeConstants.spacing8 - ThemeConstants.dividerThickness;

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
        // The fill and the indicator are clipped to the pill, as the
        // indicator goes a little past the end while it settles.
        child: ClipRRect(
          borderRadius: BorderRadius.circular(ThemeConstants.radiusPill),
          child: Padding(
            padding: const EdgeInsetsDirectional.all(ThemeConstants.spacing8),
            child: LayoutBuilder(
              builder: (context, constraints) {
                final maxExtent =
                    constraints.maxWidth - CheckoutConstants.slideIndicatorSize;

                return SizedBox(
                  height: CheckoutConstants.slideIndicatorSize,
                  child: AnimatedBuilder(
                    animation: Listenable.merge([_progress, _paid]),
                    builder: (context, child) {
                      final progress = _progress.value;
                      final paid = _paid.value.clamp(0.0, 1.0);
                      final offset = progress * maxExtent;

                      return Stack(
                        clipBehavior: Clip.none,
                        children: [
                          // The brand color fills the track up to the
                          // indicator, and as far past it as the track does at
                          // rest: out into the padding, inside the outline.
                          PositionedDirectional(
                            start: -fillInset,
                            top: -fillInset,
                            bottom: -fillInset,
                            width: math.max(
                              0,
                              offset +
                                  CheckoutConstants.slideIndicatorSize +
                                  2 * fillInset,
                            ),
                            child: Opacity(
                              opacity:
                                  (progress *
                                          CheckoutConstants.slideFillFadeSpeed)
                                      .clamp(0.0, 1.0),
                              child: DecoratedBox(
                                decoration: BoxDecoration(
                                  color: colorScheme.primary,
                                  borderRadius: BorderRadius.circular(
                                    ThemeConstants.radiusPill,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          // Figma's label box ends one indicator width short of
                          // the slider's end, which puts the text slightly
                          // off-center. It fades out as the indicator covers
                          // it, and "Paid" takes its place once confirmed.
                          Positioned.fill(
                            child: Padding(
                              padding: const EdgeInsetsDirectional.only(
                                start:
                                    CheckoutConstants.slideIndicatorSize +
                                    ThemeConstants.spacing12,
                                end: CheckoutConstants.slideIndicatorSize,
                              ),
                              child: Stack(
                                alignment: Alignment.center,
                                children: [
                                  Opacity(
                                    opacity:
                                        (1 -
                                                progress *
                                                    CheckoutConstants
                                                        .slideLabelFadeSpeed)
                                            .clamp(0.0, 1.0),
                                    child: Text(
                                      LabelKeys.checkoutPayNow.tr,
                                      style: theme.textTheme.labelLarge
                                          ?.copyWith(
                                            color: colorScheme.onSurface,
                                          ),
                                    ),
                                  ),
                                  Opacity(
                                    opacity: paid,
                                    child: Text(
                                      LabelKeys.checkoutPaid.tr,
                                      style: theme.textTheme.labelLarge
                                          ?.copyWith(
                                            color: colorScheme.onPrimary,
                                          ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          PositionedDirectional(
                            start: offset,
                            child: GestureDetector(
                              onHorizontalDragStart: _onDragStart,
                              onHorizontalDragUpdate: (details) =>
                                  _onDragUpdate(details, maxExtent),
                              onHorizontalDragEnd: (details) => _onDragEnd(
                                _towardsEnd(details.primaryVelocity ?? 0) /
                                    maxExtent,
                              ),
                              onHorizontalDragCancel: () => _onDragEnd(0),
                              child: SizedBox.square(
                                dimension: CheckoutConstants.slideIndicatorSize,
                                child: Stack(
                                  alignment: Alignment.center,
                                  children: [
                                    HomeSvgIcon(
                                      AssetsConstants.checkoutSlideIndicator,
                                      size:
                                          CheckoutConstants.slideIndicatorSize,
                                      recolor:
                                          theme.brightness == Brightness.dark
                                          ? {
                                              AppColorsDefault.primary90:
                                                  colorScheme.surface,
                                            }
                                          : null,
                                    ),
                                    // The arrow gives way to a check: a disc
                                    // the circle's color covers it as it fades
                                    // in, and the check grows on that.
                                    Opacity(
                                      opacity: paid,
                                      child: DecoratedBox(
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          color: colorScheme.onSurface,
                                        ),
                                        child: SizedBox.square(
                                          dimension: CheckoutConstants
                                              .slideIndicatorSize,
                                        ),
                                      ),
                                    ),
                                    Opacity(
                                      opacity: paid,
                                      child: Transform.scale(
                                        scale:
                                            CheckoutConstants
                                                .slideCheckStartScale +
                                            (1 -
                                                    CheckoutConstants
                                                        .slideCheckStartScale) *
                                                paid,
                                        child: HomeSvgIcon(
                                          AssetsConstants.myStreakCheck,
                                          size: ThemeConstants.iconSize24,
                                          color: onIndicator,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
