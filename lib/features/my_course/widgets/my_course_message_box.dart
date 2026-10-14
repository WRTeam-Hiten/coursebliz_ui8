// ────────────────────────────────────────────────────────────────
// MyCourseMessageBox
// Figma's "Message Sendbox", pinned to the bottom of the Discussion tab: a
// "Type Message" pill and a round send button on a white bar under a hairline
// top border. The pill takes typing and the send button clears it (there is no
// chat to post to yet).
//
// The bar adds the system navigation inset to its own bottom padding, so its
// fill reaches the screen's bottom edge.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../commons/widgets/round_button.dart';
import '../../../core/constants/assets_constants.dart';
import '../../../core/constants/label_keys.dart';
import '../../../core/constants/theme_constants.dart';
import '../../../core/theme/app_color_extension.dart';
import '../../home/widgets/home_content_width.dart';
import '../../home/widgets/home_svg_icon.dart';
import '../constants/my_course_constants.dart';

class MyCourseMessageBox extends StatefulWidget {
  const MyCourseMessageBox({super.key});

  @override
  State<MyCourseMessageBox> createState() => _MyCourseMessageBoxState();
}

class _MyCourseMessageBoxState extends State<MyCourseMessageBox> {
  final TextEditingController _controller = TextEditingController();

  void _send() {
    _controller.clear();
    FocusScope.of(context).unfocus();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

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
          child: Row(
            spacing: ThemeConstants.spacing12,
            children: [
              Expanded(
                child: _Input(controller: _controller, onSubmitted: _send),
              ),
              _SendButton(onTap: _send),
            ],
          ),
        ),
      ),
    );
  }
}

class _Input extends StatelessWidget {
  const _Input({required this.controller, required this.onSubmitted});

  final TextEditingController controller;
  final VoidCallback onSubmitted;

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
                child: TextField(
                  controller: controller,
                  textInputAction: TextInputAction.send,
                  onSubmitted: (_) => onSubmitted(),
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: colorScheme.onSurface,
                  ),
                  decoration: InputDecoration(
                    isCollapsed: true,
                    border: InputBorder.none,
                    hintText: LabelKeys.myCourseTypeMessage.tr,
                    hintMaxLines: 1,
                    hintStyle: theme.textTheme.labelLarge?.copyWith(
                      color: colorScheme.onSurfaceVariant,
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

class _SendButton extends StatelessWidget {
  const _SendButton({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return RoundButton(
      color: Theme.of(context).colorScheme.primary,
      padding: ThemeConstants.spacing12,
      onTap: onTap,
      child: const HomeSvgIcon(
        AssetsConstants.myCourseSend,
        size: ThemeConstants.iconSize24,
      ),
    );
  }
}
