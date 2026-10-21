// ────────────────────────────────────────────────────────────────
// AppErrorState
// What a page shows when its data could not be loaded: a bold title, a
// muted message and a "Try Again" pill, centered in the space it is given
// and clear of the system navigation inset. Scrolls only when the space is
// shorter than the content.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_content_width.dart';
import 'package:foxora/commons/widgets/app_pill_button.dart';
import 'package:foxora/core/constants/app_strings.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/utils/extensions/context_extensions.dart';
import 'package:get/get.dart';

/// A full-page error with a retry action.
class AppErrorState extends StatelessWidget {
  /// Shows the error; [onRetry] null hides the retry pill.
  const AppErrorState({super.key, this.onRetry, this.title, this.message});

  /// Called by the "Try Again" pill.
  final VoidCallback? onRetry;

  /// The bold line (already translated); null uses the shared one.
  final String? title;

  /// The explanation (already translated); null uses the shared one.
  final String? message;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final text = context.text;
    final onRetry = this.onRetry;

    return CustomScrollView(
      slivers: [
        SliverFillRemaining(
          hasScrollBody: false,
          child: Padding(
            padding: context.scrollPadding(),
            child: AppContentWidth(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                spacing: AppSpacing.s1Half,
                children: [
                  Text(
                    title ?? AppStrings.commonErrorTitle.tr,
                    textAlign: TextAlign.center,
                    style: text.headlineSmall?.copyWith(
                      color: colors.onSurface,
                    ),
                  ),
                  Text(
                    message ?? AppStrings.commonErrorMessage.tr,
                    textAlign: TextAlign.center,
                    style: text.bodyMedium?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                  if (onRetry != null)
                    Padding(
                      padding: const EdgeInsetsDirectional.only(
                        top: AppSpacing.s5,
                      ),
                      child: AppPillButton(
                        label: AppStrings.commonRetry.tr,
                        color: colors.inverseSurface,
                        labelColor: colors.onInverseSurface,
                        onTap: onRetry,
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
