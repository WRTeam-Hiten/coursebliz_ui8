// ────────────────────────────────────────────────────────────────
// MyCourseMessageBubble
// One chat bubble. Messages from others are primary pills with a square top
// start corner; the first bubble of a group carries that tail and the rest are
// plain 12-radius cards. The user's own message is a lighter pill with the
// square corner on the top end.
//
// The pieces of a message sit 6 apart on one line (wrapping only when text is
// large); a long text wraps at the bubble's maximum width.
// Local state: none.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/features/my_course/constants/my_course_constants.dart';
import 'package:foxora/features/my_course/models/my_course_message.dart';

class MyCourseMessageBubble extends StatelessWidget {
  const MyCourseMessageBubble({
    required this.message,
    super.key,
    this.isOwn = false,
    this.hasTail = false,
  });

  final MyCourseMessage message;
  final bool isOwn;

  // Whether this is the first bubble of its group (always true for the own
  // message's pill shape, which has no plain variant).
  final bool hasTail;

  static const BorderRadiusGeometry _incomingTail =
      BorderRadiusDirectional.only(
        topEnd: Radius.circular(AppRadius.pill),
        bottomEnd: Radius.circular(AppRadius.pill),
        bottomStart: Radius.circular(AppRadius.md),
      );
  static const BorderRadiusGeometry _own = BorderRadiusDirectional.only(
    topStart: Radius.circular(AppRadius.pill),
    bottomStart: Radius.circular(AppRadius.pill),
    bottomEnd: Radius.circular(MyCourseConstants.ownMessageCornerRadius),
  );

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final textStyle = theme.textTheme.bodyMedium?.copyWith(
      color: isOwn ? colorScheme.primary : colorScheme.onPrimary,
    );

    return ConstrainedBox(
      constraints: const BoxConstraints(
        maxWidth: MyCourseConstants.messageBubbleMaxWidth,
      ),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: isOwn ? colorScheme.primaryFixedDim : colorScheme.primary,
          borderRadius: isOwn
              ? _own
              : hasTail
              ? _incomingTail
              : BorderRadius.circular(AppRadius.md),
        ),
        child: Padding(
          padding: const EdgeInsetsDirectional.symmetric(
            horizontal: AppSpacing.s4,
            vertical: AppSpacing.s3,
          ),
          child: Wrap(
            spacing: AppSpacing.s1Half,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              for (final part in message.parts)
                Text(
                  part.text,
                  style: part.isMention
                      ? textStyle?.copyWith(
                          decoration: TextDecoration.underline,
                        )
                      : textStyle,
                ),
            ],
          ),
        ),
      ),
    );
  }
}
