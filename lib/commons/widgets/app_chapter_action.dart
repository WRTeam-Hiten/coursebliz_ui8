// ────────────────────────────────────────────────────────────────
// AppChapterAction
// Internal to AppChapterRow (not exported from the widgets barrel): the round
// button at the end of a chapter row. Its fill and glyph follow the status
// (check on the primary container, play on primary, lock on the low fill).
// Without a tap handler it is a still circle; the syllabus variant is an
// AppRoundButton; the others ripple inside the fill, and the running-course
// variant also squeezes while held. A tappable button answers taps across
// 44 × 44 and is read out with the chapter's title.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_chapter_status.dart';
import 'package:foxora/commons/widgets/app_icon.dart';
import 'package:foxora/commons/widgets/app_round_button.dart';
import 'package:foxora/commons/widgets/app_spring_press.dart';
import 'package:foxora/commons/widgets/app_tap_target.dart';
import 'package:foxora/core/constants/app_assets.dart';
import 'package:foxora/core/constants/app_strings.dart';
import 'package:foxora/core/theme/app_motion.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:get/get.dart';

/// Which AppChapterRow constructor drew the row. Internal to AppChapterRow.
enum AppChapterRowVariant {
  /// A running course's chapter (the default constructor).
  progress,

  /// A chapter of a course's syllabus.
  syllabus,

  /// A chapter of an enrolled course.
  tracked,
}

/// An AppChapterRow's round button. Internal to AppChapterRow.
class AppChapterAction extends StatelessWidget {
  /// The button for a chapter titled [title] at [status], drawn as [variant]
  /// asks; a null [onTap] draws it still.
  const AppChapterAction({
    required this.title,
    required this.status,
    required this.variant,
    required this.onTap,
    super.key,
  });

  /// The chapter's title, read out with the button.
  final String title;

  /// Where the chapter stands.
  final AppChapterStatus status;

  /// The row's variant.
  final AppChapterRowVariant variant;

  /// Called on tap; null draws the button still.
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final (color, icon, label) = switch (status) {
      AppChapterStatus.completed => (
        colorScheme.primaryContainer,
        const _CompletedCheck(),
        AppStrings.chapterCompletedLabel,
      ),
      AppChapterStatus.inProgress => (
        colorScheme.primary,
        const AppIcon(AppAssets.homeChapterPlay, size: AppIconSize.s18),
        AppStrings.chapterPlayLabel,
      ),
      AppChapterStatus.locked => (
        colorScheme.surfaceContainerLow,
        AppIcon(
          variant == AppChapterRowVariant.progress
              ? AppAssets.homeChapterLocked
              : AppAssets.myCourseLock,
          size: AppIconSize.s18,
        ),
        AppStrings.chapterLockedLabel,
      ),
    };
    final onTap = this.onTap;
    if (onTap == null) {
      return DecoratedBox(
        decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        child: Padding(
          padding: const EdgeInsetsDirectional.all(AppSpacing.s2),
          child: icon,
        ),
      );
    }

    final semanticLabel = label.trParams({'title': title});
    // AppRoundButton brings its own 44 × 44 tap target and label.
    if (variant == AppChapterRowVariant.syllabus) {
      return AppRoundButton(
        color: color,
        padding: AppSpacing.s2,
        onTap: onTap,
        semanticLabel: semanticLabel,
        child: icon,
      );
    }

    final circle = _InkCircle(color: color, onTap: onTap, child: icon);

    return Semantics(
      button: true,
      label: semanticLabel,
      excludeSemantics: true,
      child: AppTapTarget(
        child: variant == AppChapterRowVariant.progress
            ? AppSpringPress(
                pressedScale: AppMotion.pressScaleRound,
                child: circle,
              )
            : circle,
      ),
    );
  }
}

// A circle of [color] around [child] that ripples inside the fill on a tap.
// The ink sits inside the fill, so a tappable button keeps the exact geometry
// of a still one.
class _InkCircle extends StatelessWidget {
  const _InkCircle({
    required this.color,
    required this.onTap,
    required this.child,
  });

  final Color color;
  final VoidCallback onTap;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
      child: Material(
        type: MaterialType.transparency,
        shape: const CircleBorder(),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsetsDirectional.all(AppSpacing.s2),
            child: child,
          ),
        ),
      ),
    );
  }
}

// The completed chapter's check mark in its 18 icon box. The exported glyph
// (its stroke overhang included) sits at its own offset inside the box. It
// uses Positioned (left/top), not PositionedDirectional: a check mark is not
// mirrored in right-to-left layouts.
class _CompletedCheck extends StatelessWidget {
  const _CompletedCheck();

  static const double _glyphWidth = 13.1679;
  static const double _glyphHeight = 9.45483;
  static const double _glyphLeft = 2.25;
  static const double _glyphTop = 4.0074;

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      width: AppIconSize.s18,
      height: AppIconSize.s18,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(
            left: _glyphLeft,
            top: _glyphTop,
            child: AppIcon(
              AppAssets.myCourseCheck,
              size: _glyphWidth,
              height: _glyphHeight,
            ),
          ),
        ],
      ),
    );
  }
}
