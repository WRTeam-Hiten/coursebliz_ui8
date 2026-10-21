// ────────────────────────────────────────────────────────────────
// FavoriteHeartIcon
// The heart on a course's like button: the outline Figma draws, or a red filled
// heart once the course is a favorite. Favoriting pops the heart past full
// size on a spring and settles it, fills it in, and flies a ring of specks out
// of it; un-favoriting dips it and empties it. Tapping is left to the button
// around it (see FavoritesService.toggle); the heart follows
// FavoritesService.keys, so it changes wherever the course is hearted.
// ────────────────────────────────────────────────────────────────
import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_icon.dart';
import 'package:foxora/core/constants/app_assets.dart';
import 'package:foxora/core/constants/app_strings.dart';
import 'package:foxora/core/constants/spring_constants.dart';
import 'package:foxora/core/data/favorites_service.dart';
import 'package:foxora/core/theme/app_motion.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/utils/extensions/context_extensions.dart';
import 'package:foxora/utils/spring_animation.dart';
import 'package:get/get.dart';

class FavoriteHeartIcon extends StatelessWidget {
  const FavoriteHeartIcon({required this.favoriteKey, super.key});

  final String favoriteKey;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<List<String>>(
      valueListenable: FavoritesService.instance.keys,
      builder: (context, keys, _) {
        final isFavorite = keys.contains(favoriteKey);

        // Read out by the button around it, which names what a tap will do.
        return Semantics(
          label:
              (isFavorite ? AppStrings.favoriteRemove : AppStrings.favoriteAdd)
                  .tr,
          child: _HeartMotion(isFavorite: isFavorite),
        );
      },
    );
  }
}

class _HeartMotion extends StatefulWidget {
  const _HeartMotion({required this.isFavorite});

  final bool isFavorite;

  @override
  State<_HeartMotion> createState() => _HeartMotionState();
}

class _HeartMotionState extends State<_HeartMotion>
    with TickerProviderStateMixin {
  // The heart's scale. Unbounded, since the pop overshoots full size.
  late final AnimationController _pop = AnimationController.unbounded(
    vsync: this,
    value: 1,
  );

  // 0 is the outline, 1 the filled heart.
  late final AnimationController _fill = AnimationController(
    vsync: this,
    value: widget.isFavorite ? 1 : 0,
  );

  // How far the specks have flown: 0 at the heart, 1 at their furthest.
  late final AnimationController _burst = AnimationController(vsync: this);

  @override
  void didUpdateWidget(_HeartMotion oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.isFavorite == widget.isFavorite) return;

    // A phone set to reduce motion changes the heart without the show.
    if (MediaQuery.disableAnimationsOf(context)) {
      _pop.value = 1;
      _fill.value = widget.isFavorite ? 1 : 0;
      return;
    }

    if (widget.isFavorite) {
      unawaited(
        _pop.springTo(
          1,
          SpringConstants.celebration,
          from: AppMotion.heartPopStartScale,
          velocity: AppMotion.heartPopKick,
        ),
      );
      unawaited(
        _burst.springTo(1, SpringConstants.spatialSlow, from: 0, velocity: 0),
      );
    } else {
      unawaited(
        _pop.springTo(
          1,
          SpringConstants.celebration,
          from: 1,
          velocity: AppMotion.heartDipKick,
        ),
      );
    }
    unawaited(
      _fill.springTo(widget.isFavorite ? 1 : 0, SpringConstants.effectsDefault),
    );
  }

  @override
  void dispose() {
    _pop.dispose();
    _fill.dispose();
    _burst.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final burstColors = [colorScheme.error, context.appColors.warning];

    return AnimatedBuilder(
      animation: Listenable.merge([_pop, _fill, _burst]),
      builder: (context, _) => SizedBox.square(
        dimension: AppIconSize.s18,
        child: CustomPaint(
          painter: _BurstPainter(progress: _burst.value, colors: burstColors),
          child: Transform.scale(
            scale: _pop.value,
            child: Stack(
              children: [
                Opacity(
                  opacity: 1 - _fill.value,
                  child: const AppIcon(
                    AppAssets.homeHeart,
                    size: AppIconSize.s18,
                  ),
                ),
                Opacity(
                  opacity: _fill.value,
                  child: AppIcon(
                    AppAssets.homeHeartFilled,
                    size: AppIconSize.s18,
                    color: colorScheme.error,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// The specks around a new favorite: a ring that flies outward from the heart,
// shrinking, and is brightest halfway out, so it is gone again at both ends.
// Drawn outside the painter's box on purpose.
class _BurstPainter extends CustomPainter {
  const _BurstPainter({required this.progress, required this.colors});

  final double progress;
  final List<Color> colors;

  @override
  void paint(Canvas canvas, Size size) {
    final t = progress.clamp(0.0, 1.0);
    final alpha = math.sin(math.pi * t);
    if (alpha <= 0) return;

    final center = size.center(Offset.zero);
    final radius =
        AppMotion.heartBurstDotSize /
        2 *
        (1 - (1 - AppMotion.heartBurstEndScale) * t);

    for (var i = 0; i < AppMotion.heartBurstDots; i++) {
      final angle = 2 * math.pi * i / AppMotion.heartBurstDots;
      canvas.drawCircle(
        center +
            Offset.fromDirection(
              angle,
              AppMotion.heartBurstRadius * progress,
            ),
        radius,
        Paint()..color = colors[i % colors.length].withValues(alpha: alpha),
      );
    }
  }

  @override
  bool shouldRepaint(_BurstPainter oldDelegate) =>
      oldDelegate.progress != progress ||
      !listEquals(oldDelegate.colors, colors);
}
