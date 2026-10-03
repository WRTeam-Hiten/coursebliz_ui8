// ────────────────────────────────────────────────────────────────
// MyCourseMessageBubble
// One chat bubble. Messages from others are primary pills with a square top
// start corner; the first bubble of a group carries that tail and the rest are
// plain 12-radius cards. The user's own message is a lighter pill with the
// square corner on the top end.
//
// The pieces of a message sit 6 apart on one line (wrapping only when text is
// large); a long text wraps at the bubble's maximum width.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';

import '../../../core/constants/theme_constants.dart';
import '../constants/my_course_constants.dart';
import '../models/my_course_message.dart';

class MyCourseMessageBubble extends StatelessWidget {
  const MyCourseMessageBubble({
    super.key,
    required this.message,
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
        topEnd: Radius.circular(ThemeConstants.radiusPill),
        bottomEnd: Radius.circular(ThemeConstants.radiusPill),
        bottomStart: Radius.circular(ThemeConstants.radius12),
      );
  static const BorderRadiusGeometry _own = BorderRadiusDirectional.only(
    topStart: Radius.circular(ThemeConstants.radiusPill),
    bottomStart: Radius.circular(ThemeConstants.radiusPill),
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
              : BorderRadius.circular(ThemeConstants.radius12),
        ),
        child: Padding(
          padding: const EdgeInsetsDirectional.symmetric(
            horizontal: ThemeConstants.spacing16,
            vertical: ThemeConstants.spacing12,
          ),
          child: Wrap(
            spacing: ThemeConstants.spacing6,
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
