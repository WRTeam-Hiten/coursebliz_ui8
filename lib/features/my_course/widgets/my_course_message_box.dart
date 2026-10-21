// ────────────────────────────────────────────────────────────────
// MyCourseMessageBox
// Figma's "Message Sendbox", pinned to the bottom of the Discussion tab: a
// "Type Message" pill and a round send button on a white bar under a hairline
// top border (AppStickyBar, without its shadow). The pill takes typing and the
// send button clears it (the demo chat has nowhere to post to). The send icon
// mirrors in right-to-left layouts.
//
// The bar adds the system navigation inset to its own bottom padding, so its
// fill reaches the screen's bottom edge.
// Local state: the message being typed.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_icon.dart';
import 'package:foxora/commons/widgets/app_round_button.dart';
import 'package:foxora/commons/widgets/app_sticky_bar.dart';
import 'package:foxora/core/constants/app_assets.dart';
import 'package:foxora/core/constants/app_strings.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/features/my_course/constants/my_course_constants.dart';
import 'package:get/get.dart';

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
    return AppStickyBar(
      showShadow: false,
      child: Row(
        spacing: AppSpacing.s3,
        children: [
          Expanded(
            child: _Input(controller: _controller, onSubmitted: _send),
          ),
          _SendButton(onTap: _send),
        ],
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
        borderRadius: BorderRadius.circular(AppRadius.pill),
      ),
      child: ConstrainedBox(
        constraints: const BoxConstraints(
          minHeight: MyCourseConstants.messageInputHeight,
        ),
        child: Padding(
          padding: const EdgeInsetsDirectional.symmetric(
            horizontal: AppSpacing.s3Half,
            vertical: AppSpacing.s3,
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
                    hintText: AppStrings.myCourseTypeMessage.tr,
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
    return AppRoundButton(
      color: Theme.of(context).colorScheme.primary,
      padding: AppSpacing.s3,
      onTap: onTap,
      semanticLabel: AppStrings.commonSendMessage.tr,
      child: const AppIcon(
        AppAssets.myCourseSend,
        size: AppIconSize.s24,
      ),
    );
  }
}
