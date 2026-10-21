// ────────────────────────────────────────────────────────────────
// PurchaseHistoryStatusChip
// Figma's "Status": a small rounded tag, "Pending" on the warning tint and
// "Success" on the success one.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/core/constants/app_strings.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/features/purchase_history/models/purchase_item.dart';
import 'package:foxora/utils/extensions/context_extensions.dart';
import 'package:get/get.dart';

class PurchaseHistoryStatusChip extends StatelessWidget {
  const PurchaseHistoryStatusChip({required this.status, super.key});

  final PurchaseStatus status;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final isPending = status == PurchaseStatus.pending;
    final foreground = isPending ? colors.warning : colors.success;
    final background = isPending
        ? colors.warningContainer
        : colors.successContainer;
    final label = isPending
        ? AppStrings.purchaseHistoryStatusPending
        : AppStrings.purchaseHistoryStatusSuccess;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(AppRadius.xs),
      ),
      child: Padding(
        padding: const EdgeInsetsDirectional.symmetric(
          horizontal: AppSpacing.s3,
          vertical: AppSpacing.s1Half,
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
