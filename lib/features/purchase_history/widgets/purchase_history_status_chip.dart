// ────────────────────────────────────────────────────────────────
// PurchaseHistoryStatusChip
// Figma's "Status": a small rounded tag, "Pending" on the warning tint and
// "Success" on the success one.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/label_keys.dart';
import '../../../core/constants/theme_constants.dart';
import '../../../core/theme/app_color_extension.dart';
import '../models/purchase_item.dart';

class PurchaseHistoryStatusChip extends StatelessWidget {
  const PurchaseHistoryStatusChip({super.key, required this.status});

  final PurchaseStatus status;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColorExtension;
    final isPending = status == PurchaseStatus.pending;
    final foreground = isPending ? colors.warning : colors.success;
    final background = isPending
        ? colors.warningContainer
        : colors.successContainer;
    final label = isPending
        ? LabelKeys.purchaseHistoryStatusPending
        : LabelKeys.purchaseHistoryStatusSuccess;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(ThemeConstants.radius6),
      ),
      child: Padding(
        padding: const EdgeInsetsDirectional.symmetric(
          horizontal: ThemeConstants.spacing12,
          vertical: ThemeConstants.spacing6,
        ),
        child: Text(
          label.tr,
          softWrap: false,
          style: Theme.of(
            context,
          ).textTheme.labelMedium?.copyWith(color: foreground),
        ),
      ),
    );
  }
}
