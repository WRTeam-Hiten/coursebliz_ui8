// ────────────────────────────────────────────────────────────────
// CheckoutSlideToPay
// Figma's "Pay Now" slider: a pill track (CheckoutSlideTrack: the fill and
// the centered label) holding a dark round indicator (CheckoutSlideThumb).
// Dragging the indicator to the far end confirms; letting go short of
// CheckoutConstants.slideCompleteThreshold springs it back.
//
// The indicator moves on a spring: let go short of the end and it returns
// carrying the speed the finger had, and it goes a little past either end
// before it settles. Confirming fills the track behind it with the brand color
// as it goes, "Pay Now" gives way to "Paid", and the arrow turns into a check.
//
// After confirming it calls `onCompleted`, waits a beat and slides back to
// the start. Screen-reader users get a plain tap action instead of a drag. A
// phone set to reduce motion has the indicator follow the finger and jump to
// where it is going.
// Local state: the indicator's position, the paid amount and whether a
// confirmed slide is still settling.
// ────────────────────────────────────────────────────────────────
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:foxora/core/constants/app_strings.dart';
import 'package:foxora/core/constants/spring_constants.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/features/checkout/constants/checkout_constants.dart';
import 'package:foxora/features/checkout/widgets/checkout_slide_thumb.dart';
import 'package:foxora/features/checkout/widgets/checkout_slide_track.dart';
import 'package:foxora/utils/extensions/context_extensions.dart';
import 'package:foxora/utils/spring_animation.dart';
import 'package:get/get.dart';

class CheckoutSlideToPay extends StatefulWidget {
  const CheckoutSlideToPay({super.key, this.amountLabel, this.onCompleted});

  /// The formatted amount being paid, read out after "Pay Now".
  final String? amountLabel;

  /// Called once the slider has been slid all the way across.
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
  double _towardsEnd(double delta) => context.isRtl ? -delta : delta;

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
      unawaited(_complete(velocity: velocity));
    } else {
      unawaited(_moveTo(0, velocity: velocity));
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
      unawaited(_paid.springTo(end, SpringConstants.effectsDefault));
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
    final colors = context.colors;

    return Semantics(
      button: true,
      label: AppStrings.checkoutPayNow.tr,
      value: widget.amountLabel,
      onTap: () => unawaited(_complete()),
      excludeSemantics: true,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: colors.surfaceContainerLow,
          borderRadius: BorderRadius.circular(AppRadius.pill),
          border: Border.all(color: colors.surfaceDim),
        ),
        // The fill and the indicator are clipped to the pill, as the
        // indicator goes a little past the end while it settles. The 1px
        // outline is drawn inside the 8 padding, as Figma's stroke is, so the
        // slider is 40 + 2 x 8 = 56 tall.
        child: ClipRRect(
          borderRadius: BorderRadius.circular(AppRadius.pill),
          child: Padding(
            padding: const EdgeInsetsDirectional.all(AppSpacing.s2),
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

                      return Stack(
                        clipBehavior: Clip.none,
                        children: [
                          Positioned.fill(
                            child: CheckoutSlideTrack(
                              progress: progress,
                              paid: paid,
                              maxExtent: maxExtent,
                            ),
                          ),
                          PositionedDirectional(
                            start: progress * maxExtent,
                            child: GestureDetector(
                              onHorizontalDragStart: _onDragStart,
                              onHorizontalDragUpdate: (details) =>
                                  _onDragUpdate(details, maxExtent),
                              onHorizontalDragEnd: (details) => _onDragEnd(
                                _towardsEnd(details.primaryVelocity ?? 0) /
                                    maxExtent,
                              ),
                              onHorizontalDragCancel: () => _onDragEnd(0),
                              child: CheckoutSlideThumb(paid: paid),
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
