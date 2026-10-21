// ────────────────────────────────────────────────────────────────
// AppStepConnector
// The 32-high strip between two steps of a vertical path (chapters, streak
// goals): a 24-wide track under the steps' status dots, holding a dashed (five
// 2-wide bars with 2 between them) or solid line, and a hairline running from
// beside the track to the end of the row.
// Variants:
//   .dashed   — square bars, primary when lit, surfaceContainer when not;
//               the hairline starts 12 after the track.
//   .solid    — one primary bar down the whole track; hairline 12 after it.
//   .progress — rounded primary bars; the hairline starts right at the track.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_hairline.dart';
import 'package:foxora/core/theme/app_spacing.dart';

enum _AppStepConnectorVariant { dashed, solid, progress }

/// The connector between two steps of a vertical path, beside a hairline.
class AppStepConnector extends StatelessWidget {
  /// A dashed connector, in the primary color when [isLit] and gray when not.
  const AppStepConnector.dashed({required this.isLit, super.key})
    : _variant = _AppStepConnectorVariant.dashed;

  /// A solid primary connector, for a step that is done.
  const AppStepConnector.solid({super.key})
    : isLit = true,
      _variant = _AppStepConnectorVariant.solid;

  /// A dashed primary connector with rounded bars, its hairline starting
  /// right beside it (a running course's chapters).
  const AppStepConnector.progress({super.key})
    : isLit = true,
      _variant = _AppStepConnectorVariant.progress;

  /// The connector's full height.
  static const double height = 32;

  /// The width of the track: a status dot's width.
  static const double trackWidth = AppIconSize.s24;

  static const int _barCount = 5;
  static const double _barWidth = 2;
  static const double _barGap = AppSpacing.sHalf;
  static const double _progressBarRadius = 1;
  static const double _hairlineGap = AppSpacing.s3;
  static const double _progressHairlineGap = 0;

  /// Whether the line is drawn in the primary color rather than gray.
  final bool isLit;

  final _AppStepConnectorVariant _variant;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final color = isLit ? colorScheme.primary : colorScheme.surfaceContainer;
    final bars = _variant == _AppStepConnectorVariant.solid ? 1 : _barCount;
    final radius = _variant == _AppStepConnectorVariant.progress
        ? BorderRadius.circular(_progressBarRadius)
        : null;

    return SizedBox(
      height: height,
      child: Row(
        spacing: _variant == _AppStepConnectorVariant.progress
            ? _progressHairlineGap
            : _hairlineGap,
        children: [
          SizedBox(
            width: trackWidth,
            // Each bar takes an equal share of the height left after the
            // gaps: five bars of 4.8 with 2 between them.
            child: Column(
              spacing: _barGap,
              children: [
                for (var i = 0; i < bars; i++)
                  Expanded(
                    child: SizedBox(
                      width: _barWidth,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          color: color,
                          borderRadius: radius,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
          const Expanded(child: AppHairline()),
        ],
      ),
    );
  }
}
