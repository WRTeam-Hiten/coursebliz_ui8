// ────────────────────────────────────────────────────────────────
// PurchaseHistoryCard
// Figma's "Purchase History Card": a white 12-radius card with the status and
// the time on top, the course and its price, a hairline, then how it was paid
// and the transaction id with its copy icon. A completed purchase adds the
// invoice and refund buttons under that. The copy icon copies the transaction
// id.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../../../commons/widgets/hairline.dart';
import '../../../commons/widgets/spring_press.dart';
import '../../../core/constants/assets_constants.dart';
import '../../../core/constants/label_keys.dart';
import '../../../core/constants/theme_constants.dart';
import '../../../utils/number_formatters.dart';
import '../../home/widgets/home_card.dart';
import '../../home/widgets/home_svg_icon.dart';
import '../constants/purchase_history_constants.dart';
import '../models/purchase_item.dart';
import 'purchase_history_actions.dart';
import 'purchase_history_status_chip.dart';

class PurchaseHistoryCard extends StatelessWidget {
  const PurchaseHistoryCard({super.key, required this.item});

  final PurchaseItem item;

  @override
  Widget build(BuildContext context) {
    return HomeCard(
      radius: ThemeConstants.radius12,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: ThemeConstants.spacing12,
        children: [
          _Header(item: item),
          _Info(item: item),
          const Hairline(),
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
      spacing: ThemeConstants.spacing10,
      children: [
        PurchaseHistoryStatusChip(status: item.status),
        Text(
          item.time,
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
      spacing: ThemeConstants.spacing6,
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
      spacing: ThemeConstants.spacing12,
      children: [
        // The two texts share the row 2 : 3 (the id is the longer), the name at
        // the start and the id against its icon as in Figma, and each scales
        // down on a narrow phone or with large text instead of one of them
        // being squeezed to nothing.
        Expanded(
          flex: PurchaseHistoryConstants.gatewayFlex,
          child: FittedBox(
            fit: BoxFit.scaleDown,
            alignment: AlignmentDirectional.centerStart,
            child: Text(
              item.gateway,
              maxLines: 1,
              softWrap: false,
              style: theme.textTheme.labelLarge?.copyWith(
                color: theme.colorScheme.onSurface,
              ),
            ),
          ),
        ),
        Expanded(
          flex: PurchaseHistoryConstants.transactionIdFlex,
          child: FittedBox(
            fit: BoxFit.scaleDown,
            alignment: AlignmentDirectional.centerEnd,
            child: Text(
              item.transactionId,
              maxLines: 1,
              softWrap: false,
              style: theme.textTheme.labelLarge?.copyWith(
                color: theme.colorScheme.primary,
              ),
            ),
          ),
        ),
        _CopyButton(transactionId: item.transactionId),
      ],
    );
  }
}

// The copy icon beside the transaction id: copies the id and says so.
class _CopyButton extends StatelessWidget {
  const _CopyButton({required this.transactionId});

  final String transactionId;

  Future<void> _copy(BuildContext context) async {
    final messenger = ScaffoldMessenger.of(context);
    final message = LabelKeys.purchaseHistoryCopied.tr;
    await Clipboard.setData(ClipboardData(text: transactionId));
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    return SpringPress(
      pressedScale: ThemeConstants.pressScaleRound,
      // The ripple needs a Material of its own above the card's fill.
      child: Material(
        type: MaterialType.transparency,
        child: InkResponse(
          onTap: () => _copy(context),
          radius: ThemeConstants.iconSize18,
          child: const HomeSvgIcon(
            AssetsConstants.purchaseHistoryCopy,
            size: ThemeConstants.iconSize18,
          ),
        ),
      ),
    );
  }
}
