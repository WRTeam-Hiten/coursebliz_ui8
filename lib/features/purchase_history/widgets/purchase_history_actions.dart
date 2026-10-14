// ────────────────────────────────────────────────────────────────
// PurchaseHistoryActions
// The two equal buttons under a completed purchase: "Download Invoice" on the
// brand tint and "Request Refund" outlined on the neutral one. Drawn as in
// Figma; neither has anything to do yet, so a tap only answers with the press
// squeeze.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../commons/utils/tap_feedback.dart';
import '../../../core/constants/label_keys.dart';
import '../../../core/constants/theme_constants.dart';
import '../../../core/theme/app_color_extension.dart';
import '../../home/constants/home_constants.dart';
import '../../home/widgets/home_button_surface.dart';

class PurchaseHistoryActions extends StatelessWidget {
  const PurchaseHistoryActions({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: ThemeConstants.spacing12,
      children: [
        Expanded(
          child: _ActionButton(
            label: LabelKeys.purchaseHistoryDownloadInvoice.tr,
            color: colorScheme.primaryContainer,
            labelColor: colorScheme.primary,
          ),
        ),
        Expanded(
          child: _ActionButton(
            label: LabelKeys.purchaseHistoryRequestRefund.tr,
            color: colorScheme.surfaceContainerLow,
            labelColor: colorScheme.onSurface,
            borderColor: context.appColorExtension.outlineDim,
          ),
        ),
      ],
    );
  }
}

class _ActionButton extends StatelessWidget {
  const _ActionButton({
    required this.label,
    required this.color,
    required this.labelColor,
    this.borderColor,
  });

  final String label;
  final Color color;
  final Color labelColor;
  final Color? borderColor;

  @override
  Widget build(BuildContext context) {
    return HomeButtonSurface(
      color: color,
      borderColor: borderColor,
      onTap: pressOnly,
      padding: const EdgeInsetsDirectional.symmetric(
        horizontal: HomeConstants.courseButtonHorizontalPadding,
        vertical: ThemeConstants.spacing12,
      ),
      child: Center(
        // Scales down if a narrow card or larger text leaves the button less
        // than the label and its 16 padding need.
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            label,
            maxLines: 1,
            softWrap: false,
            style: Theme.of(
              context,
            ).textTheme.labelLarge?.copyWith(color: labelColor),
          ),
        ),
      ),
    );
  }
}
