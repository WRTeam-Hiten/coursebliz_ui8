// ────────────────────────────────────────────────────────────────
// MyCourseDiscussionTab
// The "Discussion" tab's chat view: for each day a divider (a label between
// two fading lines) and the message groups under it, 20 apart and 16 under
// the tab strip. Incoming groups sit on the start side, the user's own on the
// end, each with a "name - time" line under its bubbles.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';

import '../../../core/constants/theme_constants.dart';
import '../../../core/theme/app_color_extension.dart';
import '../constants/my_course_constants.dart';
import '../models/my_course_message_day.dart';
import '../models/my_course_message_group.dart';
import 'my_course_message_bubble.dart';

class MyCourseDiscussionTab extends StatelessWidget {
  const MyCourseDiscussionTab({super.key, required this.days});

  final List<MyCourseMessageDay> days;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.only(top: ThemeConstants.spacing16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: ThemeConstants.spacing20,
        children: [
          for (final day in days) ...[
            _DayDivider(label: day.label, isToday: day.isToday),
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: ThemeConstants.spacing16,
              children: [
                for (final group in day.groups) _MessageGroup(group: group),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _DayDivider extends StatelessWidget {
  const _DayDivider({required this.label, required this.isToday});

  final String label;
  final bool isToday;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Row(
      spacing: ThemeConstants.spacing12,
      children: [
        const Expanded(child: _FadeLine(fadesOutAtStart: true)),
        Text(
          label,
          style: theme.textTheme.labelSmall?.copyWith(
            color: isToday ? colorScheme.primary : colorScheme.onSurface,
          ),
        ),
        const Expanded(child: _FadeLine(fadesOutAtStart: false)),
      ],
    );
  }
}

// A 1px line that fades into the panel at its outer end and reaches the
// outline color at the label. Figma draws it on the pixel row above the
// label's middle, so it is padded up by its own thickness.
class _FadeLine extends StatelessWidget {
  const _FadeLine({required this.fadesOutAtStart});

  final bool fadesOutAtStart;

  @override
  Widget build(BuildContext context) {
    final fade = Theme.of(context).colorScheme.surfaceContainerLowest;
    final outline = context.appColorExtension.outlineDim;

    return Padding(
      padding: const EdgeInsetsDirectional.only(
        bottom: MyCourseConstants.messageLineThickness,
      ),
      child: SizedBox(
        height: MyCourseConstants.messageLineThickness,
        child: DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: AlignmentDirectional.centerStart,
              end: AlignmentDirectional.centerEnd,
              colors: fadesOutAtStart ? [fade, outline] : [outline, fade],
            ),
          ),
        ),
      ),
    );
  }
}

class _MessageGroup extends StatelessWidget {
  const _MessageGroup({required this.group});

  final MyCourseMessageGroup group;

  @override
  Widget build(BuildContext context) {
    final alignment = group.isOwn
        ? CrossAxisAlignment.end
        : CrossAxisAlignment.start;

    return Column(
      crossAxisAlignment: alignment,
      spacing: ThemeConstants.spacing8,
      children: [
        Column(
          crossAxisAlignment: alignment,
          spacing: ThemeConstants.spacing6,
          children: [
            for (final (index, message) in group.messages.indexed)
              MyCourseMessageBubble(
                message: message,
                isOwn: group.isOwn,
                hasTail: index == 0,
              ),
          ],
        ),
        _Caption(sender: group.sender, time: group.time),
      ],
    );
  }
}

// "Name  -  12:20 PM": the name and dash in the strong color, the time muted.
class _Caption extends StatelessWidget {
  const _Caption({required this.sender, required this.time});

  final String? sender;
  final String time;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final sender = this.sender;
    final strong = TextStyle(color: colorScheme.onSurface);

    return Text.rich(
      TextSpan(
        style: theme.textTheme.labelSmall?.copyWith(
          color: colorScheme.onSurfaceVariant,
        ),
        children: [
          if (sender != null) ...[
            TextSpan(text: sender, style: strong),
            const TextSpan(text: '  '),
            TextSpan(text: '-', style: strong),
            const TextSpan(text: ' '),
          ],
          TextSpan(text: time),
        ],
      ),
    );
  }
}
