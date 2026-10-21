// ────────────────────────────────────────────────────────────────
// PurchaseHistoryCard
// Figma's "Purchase History Card": a white 12-radius card with the status and
// the time on top, the course and its price, a hairline, then how it was paid
// and the transaction id with its copy icon. A completed purchase adds the
// invoice and refund buttons under that. The copy icon copies the transaction
// id. Local state: none.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:foxora/commons/widgets/app_card.dart';
import 'package:foxora/commons/widgets/app_hairline.dart';
import 'package:foxora/commons/widgets/app_icon.dart';
import 'package:foxora/commons/widgets/app_snackbar.dart';
import 'package:foxora/commons/widgets/app_spring_press.dart';
import 'package:foxora/commons/widgets/app_tap_target.dart';
import 'package:foxora/core/constants/app_assets.dart';
import 'package:foxora/core/constants/app_strings.dart';
import 'package:foxora/core/theme/app_motion.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/features/purchase_history/constants/purchase_history_constants.dart';
import 'package:foxora/features/purchase_history/models/purchase_item.dart';
import 'package:foxora/features/purchase_history/models/purchase_time_formatter.dart';
import 'package:foxora/features/purchase_history/widgets/purchase_history_actions.dart';
import 'package:foxora/features/purchase_history/widgets/purchase_history_status_chip.dart';
import 'package:foxora/utils/formatters.dart';
import 'package:get/get.dart';

class PurchaseHistoryCard extends StatelessWidget {
  const PurchaseHistoryCard({required this.item, super.key});

  final PurchaseItem item;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      radius: AppRadius.md,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.s3,
        children: [
          _Header(item: item),
          _Info(item: item),
          const AppHairline(),
          _Payment(item: item),
          if (item.hasActions) const PurchaseHistoryActions(),
        ],
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.item});

  final PurchaseItem item;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      spacing: AppSpacing.s2Half,
      children: [
        PurchaseHistoryStatusChip(status: item.status),
        Text(
          PurchaseTimeFormatter.relative(item.purchasedAt),
          softWrap: false,
          style: theme.textTheme.labelMedium?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}

class _Info extends StatelessWidget {
  const _Info({required this.item});

  final PurchaseItem item;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: AppSpacing.s1Half,
      children: [
        ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: PurchaseHistoryConstants.titleMaxWidth,
            minHeight: PurchaseHistoryConstants.titleMinHeight,
          ),
          child: Align(
            alignment: AlignmentDirectional.centerStart,
            child: Text(
              item.title,
              style: theme.textTheme.titleSmall?.copyWith(
                color: theme.colorScheme.onSurface,
              ),
            ),
          ),
        ),
        Text(
          NumberFormatters.price(item.price),
          style: theme.textTheme.bodyMedium?.copyWith(
            color: theme.colorScheme.primary,
          ),
        ),
      ],
    );
  }
}

class _Payment extends StatelessWidget {
  const _Payment({required this.item});

  final PurchaseItem item;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      spacing: AppSpacing.s3,
      children: [
        // The two texts share the row 2 : 3 (the id is the longer), the name at
        // the start and the id against its icon as in Figma; a text too long
        // for its share ends in an ellipsis.
        Expanded(
          flex: PurchaseHistoryConstants.gatewayFlex,
          child: Text(
            item.gateway,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.labelLarge?.copyWith(
              color: theme.colorScheme.onSurface,
            ),
          ),
        ),
        Expanded(
          flex: PurchaseHistoryConstants.transactionIdFlex,
          child: Text(
            item.transactionId,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.end,
            style: theme.textTheme.labelLarge?.copyWith(
              color: theme.colorScheme.primary,
            ),
          ),
        ),
        _CopyButton(transactionId: item.transactionId),
      ],
    );
  }
}

// The copy icon beside the transaction id: copies the id and says so. It
// answers taps across 44 x 44 without growing.
class _CopyButton extends StatelessWidget {
  const _CopyButton({required this.transactionId});

  final String transactionId;

  Future<void> _copy() async {
    await Clipboard.setData(ClipboardData(text: transactionId));
    AppSnackbar.show(AppStrings.purchaseHistoryCopied.tr);
  }

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: AppStrings.purchaseHistoryCopyId.tr,
      child: AppTapTarget(
        child: AppSpringPress(
          pressedScale: AppMotion.pressScaleRound,
          // The ripple needs a Material of its own above the card's fill.
          child: Material(
            type: MaterialType.transparency,
            child: InkResponse(
              onTap: _copy,
              radius: AppIconSize.s18,
              child: const AppIcon(
                AppAssets.purchaseHistoryCopy,
                size: AppIconSize.s18,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
