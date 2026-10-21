// ────────────────────────────────────────────────────────────────
// AppEmptyState
// Figma's "No Search Found" body as a whole page: AppEmptyStateMessage (the
// illustration, a bold title and a muted message) centered in whatever
// height the header leaves, 16 in from every side and clear of the system
// navigation inset. It scrolls only when the keyboard leaves less room than
// the content needs.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_content_width.dart';
import 'package:foxora/commons/widgets/app_empty_state_message.dart';
import 'package:foxora/utils/extensions/context_extensions.dart';

/// A full-page empty state: illustration, title and message, centered.
class AppEmptyState extends StatelessWidget {
  /// Shows [title] over [message] (both already translated).
  const AppEmptyState({
    required this.title,
    required this.message,
    super.key,
  });

  /// The bold line under the illustration.
  final String title;

  /// The muted explanation under the title.
  final String message;

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverFillRemaining(
          hasScrollBody: false,
          child: Padding(
            // The content centers above the system navigation inset instead
            // of under it.
            padding: context.scrollPadding(),
            child: AppContentWidth(
              child: AppEmptyStateMessage(title: title, message: message),
            ),
          ),
        ),
      ],
    );
  }
}
