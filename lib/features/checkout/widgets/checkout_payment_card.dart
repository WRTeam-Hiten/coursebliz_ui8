// ────────────────────────────────────────────────────────────────
// CheckoutPaymentCard
// "Choose Payment Option": one row per method (rounded logo, name, radio).
// Exactly one method can be selected; tapping a row moves the selection to
// it. Figma designs Paytm as the selected one, so that is the starting state
// (the method flagged `isSelected`).
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/assets_constants.dart';
import '../../../core/constants/label_keys.dart';
import '../../../core/constants/theme_constants.dart';
import '../../home/widgets/home_svg_icon.dart';
import '../../home/widgets/home_thumbnail.dart';
import '../constants/checkout_constants.dart';
import '../models/checkout_payment_method.dart';
import 'checkout_section_card.dart';

class CheckoutPaymentCard extends StatefulWidget {
  const CheckoutPaymentCard({super.key, required this.methods});

  final List<CheckoutPaymentMethod> methods;

  @override
  State<CheckoutPaymentCard> createState() => _CheckoutPaymentCardState();
}

class _CheckoutPaymentCardState extends State<CheckoutPaymentCard> {
  // -1 when no method starts selected.
  late int _selectedIndex = widget.methods.indexWhere(
    (method) => method.isSelected,
  );

  @override
  Widget build(BuildContext context) {
    return CheckoutSectionCard(
      title: LabelKeys.checkoutPaymentOption.tr,
      children: [
        for (final (index, method) in widget.methods.indexed)
          _PaymentItem(
            method: method,
            isSelected: index == _selectedIndex,
            onTap: () => setState(() => _selectedIndex = index),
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

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    // The card behind paints over the page's Material, so the ripple needs
    // a Material of its own to show.
    return Semantics(
      inMutuallyExclusiveGroup: true,
      checked: isSelected,
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(ThemeConstants.radius8),
          child: Row(
            spacing: ThemeConstants.spacing14,
            children: [
              HomeThumbnail(
                asset: method.iconAsset,
                size: CheckoutConstants.paymentIconSize,
                radius: ThemeConstants.radius8,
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
                duration: ThemeConstants.selectionDuration,
                child: HomeSvgIcon(
                  isSelected
                      ? AssetsConstants.checkoutRadioSelected
                      : AssetsConstants.checkoutRadio,
                  key: ValueKey(isSelected),
                  size: ThemeConstants.iconSize24,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
