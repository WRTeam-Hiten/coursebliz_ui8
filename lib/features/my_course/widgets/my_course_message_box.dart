// ────────────────────────────────────────────────────────────────
// MyCourseMessageBox
// Figma's "Message Sendbox", pinned to the bottom of the Discussion tab: a
// "Type Message" pill and a round send button on a white bar under a hairline
// top border. Drawn static, as in Figma.
//
// The bar adds the system navigation inset to its own bottom padding, so its
// fill reaches the screen's bottom edge.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/assets_constants.dart';
import '../../../core/constants/label_keys.dart';
import '../../../core/constants/theme_constants.dart';
import '../../../core/theme/app_color_extension.dart';
import '../../home/widgets/home_content_width.dart';
import '../../home/widgets/home_svg_icon.dart';
import '../constants/my_course_constants.dart';

class MyCourseMessageBox extends StatelessWidget {
  const MyCourseMessageBox({super.key});

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerLowest,
        border: Border(
          top: BorderSide(color: context.appColorExtension.outlineDim),
        ),
      ),
      child: HomeContentWidth(
        shrinkWrapHeight: true,
        child: Padding(
          padding: EdgeInsetsDirectional.fromSTEB(
            ThemeConstants.spacing16,
            ThemeConstants.spacing16,
            ThemeConstants.spacing16,
            ThemeConstants.spacing16 + MediaQuery.paddingOf(context).bottom,
          ),
          child: const Row(
            spacing: ThemeConstants.spacing12,
            children: [
              Expanded(child: _Input()),
              _SendButton(),
            ],
          ),
        ),
      ),
    );
  }
}

class _Input extends StatelessWidget {
  const _Input();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(ThemeConstants.radiusPill),
      ),
      child: ConstrainedBox(
        constraints: const BoxConstraints(
          minHeight: MyCourseConstants.messageInputHeight,
        ),
        child: Padding(
          padding: const EdgeInsetsDirectional.symmetric(
            horizontal: ThemeConstants.spacing14,
            vertical: ThemeConstants.spacing12,
          ),
          // A Row, not an Align, so the pill keeps its own height instead of
          // filling the bar's.
          child: Row(
            children: [
              Expanded(
                child: Text(
                  LabelKeys.myCourseTypeMessage.tr,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: colorScheme.onSurfaceVariant,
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

class _SendButton extends StatelessWidget {
  const _SendButton();

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Theme.of(context).colorScheme.primary,
      ),
      child: const Padding(
        padding: EdgeInsetsDirectional.all(ThemeConstants.spacing12),
        child: HomeSvgIcon(
          AssetsConstants.myCourseSend,
          size: ThemeConstants.iconSize24,
        ),
      ),
    );
  }
}
