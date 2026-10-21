// ────────────────────────────────────────────────────────────────
// AppChapterRow
// One chapter of a course: its status dot, its title above "12 Lectures |
// 3 Assessment", and a round button at the end. The counts keep to one line
// each and end in an ellipsis when there is no room.
// Variants:
//   default    — a running course's chapter (Home, My Learning): play button
//                (primary) when active, lock (home lock glyph) when not; the
//                counts divider has a fixed height. With `onPlay` the active
//                button squeezes while held and ripples; otherwise it is still.
//   .syllabus  — a course's chapter list before enrolling: play or lock
//                button that squeezes and darkens while held (AppRoundButton);
//                the counts divider stretches to its line.
//   .tracked   — an enrolled course's chapter list: check (completed, primary
//                container), play (in progress) or lock; the button ripples
//                when it has a tap handler; the counts divider stretches.
// A tappable button answers taps across 44 × 44 and is read out with the
// chapter's title. The status enum is in app_chapter_status.dart (exported
// from here), the counts line in app_chapter_counts.dart and the round button
// in app_chapter_action.dart.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_chapter_action.dart';
import 'package:foxora/commons/widgets/app_chapter_counts.dart';
import 'package:foxora/commons/widgets/app_chapter_status.dart';
import 'package:foxora/commons/widgets/app_icon.dart';
import 'package:foxora/commons/widgets/app_step_divider.dart';
import 'package:foxora/core/constants/app_assets.dart';
import 'package:foxora/core/data/models/running_course.dart';
import 'package:foxora/core/theme/app_spacing.dart';

export 'package:foxora/commons/widgets/app_chapter_status.dart';

/// A chapter row: status dot, title and counts, and a round button.
class AppChapterRow extends StatelessWidget {
  /// A running course's `chapter`. `statDividerHeight` is the height of the
  /// divider between the counts; `onPlay` makes an active chapter's play
  /// button tappable (left out, the button is drawn still).
  const AppChapterRow({
    required this._chapter,
    super.key,
    this._statDividerHeight = AppStepDivider.defaultHeight,
    VoidCallback? onPlay,
  }) : _title = '',
       _lectures = 0,
       _assessments = 0,
       _status = AppChapterStatus.locked,
       _onTap = onPlay,
       _variant = AppChapterRowVariant.progress;

  /// A chapter of a course's syllabus: `title`, `lectures` and `assessments`
  /// counts, locked or not (`isLocked`); `onTap` runs on the round button.
  const AppChapterRow.syllabus({
    required this._title,
    required this._lectures,
    required this._assessments,
    required bool isLocked,
    required this._onTap,
    super.key,
  }) : _chapter = null,
       _status = isLocked
           ? AppChapterStatus.locked
           : AppChapterStatus.inProgress,
       _statDividerHeight = null,
       _variant = AppChapterRowVariant.syllabus;

  /// A chapter of an enrolled course: `title`, `lectures` and `assessments`
  /// counts and its `status`; `onTap`, when given, runs on the round button.
  const AppChapterRow.tracked({
    required this._title,
    required this._lectures,
    required this._assessments,
    required this._status,
    super.key,
    this._onTap,
  }) : _chapter = null,
       _statDividerHeight = null,
       _variant = AppChapterRowVariant.tracked;

  final ChapterProgress? _chapter;
  final String _title;
  final int _lectures;
  final int _assessments;
  final AppChapterStatus _status;
  final double? _statDividerHeight;
  final VoidCallback? _onTap;
  final AppChapterRowVariant _variant;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final chapter = _chapter;
    final title = chapter?.title ?? _title;
    final status = switch (chapter) {
      null => _status,
      ChapterProgress(isActive: true) => AppChapterStatus.inProgress,
      ChapterProgress() => AppChapterStatus.locked,
    };

    return Row(
      spacing: AppSpacing.s3,
      children: [
        AppIcon(
          status == AppChapterStatus.locked
              ? AppAssets.homeStatusIdle
              : AppAssets.homeStatusActive,
          size: AppIconSize.s24,
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: AppSpacing.s1Half,
            children: [
              Text(
                title,
                style: textTheme.titleSmall?.copyWith(
                  color: colorScheme.onSurface,
                ),
              ),
              AppChapterCounts(
                lectures: chapter?.lectures ?? _lectures,
                assessments: chapter?.assessments ?? _assessments,
                dividerHeight: _statDividerHeight,
              ),
            ],
          ),
        ),
        AppChapterAction(
          title: title,
          status: status,
          variant: _variant,
          onTap:
              _variant == AppChapterRowVariant.progress &&
                  status == AppChapterStatus.locked
              ? null
              : _onTap,
        ),
      ],
    );
  }
}
