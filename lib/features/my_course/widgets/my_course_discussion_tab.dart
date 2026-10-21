// ────────────────────────────────────────────────────────────────
// MyCourseDiscussionTab
// The "Discussion" tab's chat view: for each day a divider ("2 Days Ago",
// "Today" in the primary color, between two fading lines) and the message
// groups under it, 20 apart and 16 under the tab strip. Incoming groups sit on
// the start side, the user's own on the end, each with a caption under its
// bubbles ("Name  - 12:20 PM", or the time alone for the user's own). The
// chat is laid out in a Column: it scrolls with the rest of the page, whose
// tabs cross-fade in one animated box.
// Local state: none.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/core/constants/app_strings.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/features/my_course/constants/my_course_constants.dart';
import 'package:foxora/features/my_course/models/my_course_message_day.dart';
import 'package:foxora/features/my_course/models/my_course_message_group.dart';
import 'package:foxora/features/my_course/utils/my_course_formatters.dart';
import 'package:foxora/features/my_course/widgets/my_course_message_bubble.dart';
import 'package:foxora/utils/extensions/context_extensions.dart';
import 'package:get/get.dart';

class MyCourseDiscussionTab extends StatelessWidget {
  const MyCourseDiscussionTab({required this.days, super.key});

  final List<MyCourseMessageDay> days;

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();

    return Padding(
      padding: const EdgeInsetsDirectional.only(top: AppSpacing.s4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.s5,
        children: [
          for (final day in days) ...[
            _DayDivider(
              label: MyCourseFormatters.dayLabel(day.date, now),
              isToday: MyCourseFormatters.isToday(day.date, now),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: AppSpacing.s4,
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
      spacing: AppSpacing.s3,
      children: [
        const Expanded(child: _FadeLine(isFadingAtStart: true)),
        Text(
          label,
          style: theme.textTheme.labelSmall?.copyWith(
            color: isToday ? colorScheme.primary : colorScheme.onSurface,
          ),
        ),
        const Expanded(child: _FadeLine(isFadingAtStart: false)),
      ],
    );
  }
}

// A 1px line that fades into the panel at its outer end and reaches the
// outline color at the label. Figma draws it on the pixel row above the
// label's middle, so it is padded up by its own thickness.
class _FadeLine extends StatelessWidget {
  const _FadeLine({required this.isFadingAtStart});

  final bool isFadingAtStart;

  @override
  Widget build(BuildContext context) {
    final fade = Theme.of(context).colorScheme.surfaceContainerLowest;
    final outline = context.appColors.outlineDim;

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
              colors: isFadingAtStart ? [fade, outline] : [outline, fade],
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
      spacing: AppSpacing.s2,
      children: [
        Column(
          crossAxisAlignment: alignment,
          spacing: AppSpacing.s1Half,
          children: [
            for (final (index, message) in group.messages.indexed)
              MyCourseMessageBubble(
                message: message,
                isOwn: group.isOwn,
                hasTail: index == 0,
              ),
          ],
        ),
        _Caption(
          sender: group.sender,
          time: MyCourseFormatters.timeOfDay(context, group.sentAt),
        ),
      ],
    );
  }
}

// "Name  - 12:20 PM" from one translated template: the name and the text
// around it in the strong color, the time muted. Without a sender it is the
// time alone.
class _Caption extends StatelessWidget {
  const _Caption({required this.sender, required this.time});

  final String? sender;
  final String time;

  static const String _timeToken = '@time';
  static const String _senderToken = '@sender';

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final sender = this.sender;
    final strong = TextStyle(color: colorScheme.onSurface);
    final spans = <InlineSpan>[TextSpan(text: time)];
    if (sender != null) {
      // The template is split at the time, so the time keeps the muted color
      // wherever a language puts it.
      final template = AppStrings.myCourseMessageCaption.tr;
      final timeAt = template.indexOf(_timeToken);
      final before = timeAt < 0 ? template : template.substring(0, timeAt);
      final after = timeAt < 0
          ? ''
          : template.substring(timeAt + _timeToken.length);
      spans
        ..insert(
          0,
          TextSpan(
            text: before.replaceAll(_senderToken, sender),
            style: strong,
          ),
        )
        ..add(
          TextSpan(text: after.replaceAll(_senderToken, sender), style: strong),
        );
    }

    return Text.rich(
      TextSpan(
        style: theme.textTheme.labelSmall?.copyWith(
          color: colorScheme.onSurfaceVariant,
        ),
        children: spans,
      ),
    );
  }
}
