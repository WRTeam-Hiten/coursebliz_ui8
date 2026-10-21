// ────────────────────────────────────────────────────────────────
// CheckoutPaymentCard
// "Choose Payment Option": one row per method (rounded logo, name, radio).
// Exactly one method is selected; tapping a row reports it through
// `onSelected`, and the screen that owns the selection rebuilds the card.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_icon.dart';
import 'package:foxora/commons/widgets/app_tap_surface.dart';
import 'package:foxora/commons/widgets/app_thumbnail.dart';
import 'package:foxora/core/constants/app_assets.dart';
import 'package:foxora/core/constants/app_strings.dart';
import 'package:foxora/core/theme/app_motion.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/features/checkout/models/checkout_payment_method.dart';
import 'package:foxora/features/checkout/widgets/checkout_section_card.dart';
import 'package:get/get.dart';

class CheckoutPaymentCard extends StatelessWidget {
  const CheckoutPaymentCard({
    required this.methods,
    required this.selected,
    required this.onSelected,
    super.key,
  });

  final List<CheckoutPaymentMethod> methods;
  final CheckoutPaymentType selected;
  final ValueChanged<CheckoutPaymentType> onSelected;

  @override
  Widget build(BuildContext context) {
    return CheckoutSectionCard(
      title: AppStrings.checkoutPaymentOption.tr,
      children: [
        for (final method in methods)
          _PaymentItem(
            method: method,
            isSelected: method.type == selected,
            onTap: () => onSelected(method.type),
          ),
      ],
    );
  }
}

class _PaymentItem extends StatelessWidget {
  const _PaymentItem({
    required this.method,
    required this.isSelected,
    required this.onTap,
  });

  final CheckoutPaymentMethod method;
  final bool isSelected;
  final VoidCallback onTap;

  static const double _iconSize = 38;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return AppTapSurface.radio(
      selected: isSelected,
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppRadius.sm),
      child: Row(
        spacing: AppSpacing.s3Half,
        children: [
          AppThumbnail(
            asset: method.iconAsset,
            size: _iconSize,
            radius: AppRadius.sm,
          ),
          Expanded(
            child: Text(
              method.name,
              style: theme.textTheme.labelLarge?.copyWith(
                color: theme.colorScheme.onSurface,
              ),
            ),
          ),
          AnimatedSwitcher(
            duration: AppDurations.selection,
            child: AppIcon(
              isSelected
                  ? AppAssets.checkoutRadioSelected
                  : AppAssets.checkoutRadio,
              key: ValueKey(isSelected),
              size: AppIconSize.s24,
            ),
          ),
        ],
      ),
    );
  }
}
