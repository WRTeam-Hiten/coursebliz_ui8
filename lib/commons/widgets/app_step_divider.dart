// ────────────────────────────────────────────────────────────────
// AppStepDivider
// The thin vertical divider between two small stats on one line (chapters |
// hours left, lectures | assessments). Either a fixed height (16 unless a
// design asks for another) or, with `.stretch()`, the height of its line:
// place that one inside an IntrinsicHeight so the line has a height to give.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/core/theme/app_spacing.dart';

/// A 1px vertical divider between two stats on one line.
class AppStepDivider extends StatelessWidget {
  /// A divider [height] tall.
  const AppStepDivider({super.key, this.height = defaultHeight});

  /// A divider as tall as its line; wrap the line in an [IntrinsicHeight].
  const AppStepDivider.stretch({super.key}) : height = null;

  /// The height of a fixed divider unless a design asks for another.
  static const double defaultHeight = 16;

  /// The divider's height; null stretches it to its line.
  final double? height;

  @override
  Widget build(BuildContext context) {
    const divider = VerticalDivider(
      width: AppStroke.thin,
      thickness: AppStroke.thin,
    );
    final height = this.height;

    return height == null ? divider : SizedBox(height: height, child: divider);
  }
}
