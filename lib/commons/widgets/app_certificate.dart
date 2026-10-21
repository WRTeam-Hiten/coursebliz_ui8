// ────────────────────────────────────────────────────────────────
// AppCertificate
// Figma's "Certificate Preview": a dark brand panel with two stacked sheets,
// a brand-colored envelope front with a lock on its notch, and the
// "This Course Certify you as" heading over the certificate badge.
//
// Its colors are brand tones of the illustration, and the heading is white,
// whatever the theme.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_icon.dart';
import 'package:foxora/core/constants/app_assets.dart';
import 'package:foxora/core/constants/app_strings.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/utils/extensions/context_extensions.dart';
import 'package:get/get.dart';

/// The certificate artwork: an envelope and sheets on the brand color with the course title in a badge.
class AppCertificate extends StatelessWidget {
  /// Draws the certificate for [title].
  const AppCertificate({required this.title, super.key});

  /// The course title shown in the badge.
  final String title;

  static const double _artHeight = 168;
  static const double _artWidth = 358;
  static const double _backSheetHeight = 129;
  static const double _backSheetTop = 22;
  static const double _backSheetWidth = 261;
  static const double _centerNudge = 0.5;
  static const double _frontSheetHeight = 145;
  static const double _frontSheetTop = 35;
  static const double _frontSheetWidth = 294;
  static const double _height = 220;
  static const double _lockTop = 64.5;
  static const double _textBottom = 24;
  static const double _textWidth = 215;

  @override
  Widget build(BuildContext context) {
    final appColors = context.appColors;

    return ClipRRect(
      borderRadius: BorderRadius.circular(AppRadius.lg),
      child: ColoredBox(
        color: appColors.brandFixed40,
        child: SizedBox(
          height: AppCertificate._height,
          child: Stack(
            children: [
              _Sheet(
                top: AppCertificate._backSheetTop,
                width: AppCertificate._backSheetWidth,
                height: AppCertificate._backSheetHeight,
                color: appColors.brandFixed80,
                nudge: AppCertificate._centerNudge,
              ),
              _Sheet(
                top: AppCertificate._frontSheetTop,
                width: AppCertificate._frontSheetWidth,
                height: AppCertificate._frontSheetHeight,
                color: appColors.brandFixed90,
              ),
              const _EnvelopeFront(),
              _Caption(title: title),
              const _Lock(),
            ],
          ),
        ),
      ),
    );
  }
}

// A rounded sheet centered at `top`, `nudge` past the exact middle (toward the
// end side).
class _Sheet extends StatelessWidget {
  const _Sheet({
    required this.top,
    required this.width,
    required this.height,
    required this.color,
    this.nudge = 0,
  });

  final double top;
  final double width;
  final double height;
  final Color color;
  final double nudge;

  @override
  Widget build(BuildContext context) {
    return PositionedDirectional(
      top: top,
      start: nudge,
      end: -nudge,
      child: Center(
        child: SizedBox(
          width: width,
          height: height,
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(AppRadius.md),
            ),
          ),
        ),
      ),
    );
  }
}

// The envelope front runs the card's whole width at the bottom; the export
// stretches (preserveAspectRatio none), so it follows a wider card.
class _EnvelopeFront extends StatelessWidget {
  const _EnvelopeFront();

  @override
  Widget build(BuildContext context) {
    return const Positioned(
      bottom: 0,
      left: 0,
      right: 0,
      height: AppCertificate._artHeight,
      child: FittedBox(
        fit: BoxFit.fill,
        child: AppIcon(
          AppAssets.courseDetailsCertificate,
          size: AppCertificate._artWidth,
          height: AppCertificate._artHeight,
        ),
      ),
    );
  }
}

class _Caption extends StatelessWidget {
  const _Caption({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final appColors = context.appColors;

    // Figma sets the caption half a pixel past the middle, like the back sheet.
    return PositionedDirectional(
      bottom: AppCertificate._textBottom,
      start: AppCertificate._centerNudge,
      end: -AppCertificate._centerNudge,
      child: Center(
        child: SizedBox(
          width: AppCertificate._textWidth,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: AppSpacing.s1Half,
            children: [
              Text(
                AppStrings.courseDetailsCertificateHeading.tr,
                textAlign: TextAlign.center,
                style: textTheme.titleLarge?.copyWith(
                  color: appColors.onFixed,
                ),
              ),
              DecoratedBox(
                decoration: BoxDecoration(
                  color: appColors.brandFixed60,
                  borderRadius: BorderRadius.circular(AppRadius.xs),
                ),
                child: Padding(
                  padding: const EdgeInsetsDirectional.symmetric(
                    horizontal: AppSpacing.s3,
                    vertical: AppSpacing.s1Half,
                  ),
                  // The certificate is fixed artwork: a long title scales
                  // down to stay inside its badge rather than reflow it.
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      title,
                      maxLines: 1,
                      style: textTheme.labelMedium?.copyWith(
                        color: Theme.of(context).colorScheme.onPrimary,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Lock extends StatelessWidget {
  const _Lock();

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: AppCertificate._lockTop,
      left: 0,
      right: 0,
      child: Center(
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surfaceContainerLowest,
            shape: BoxShape.circle,
          ),
          child: const Padding(
            padding: EdgeInsetsDirectional.all(AppSpacing.s2),
            child: AppIcon(
              AppAssets.myCourseLock,
              size: AppIconSize.s18,
            ),
          ),
        ),
      ),
    );
  }
}
