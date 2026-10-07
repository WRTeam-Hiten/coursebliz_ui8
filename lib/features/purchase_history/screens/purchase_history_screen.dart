// ────────────────────────────────────────────────────────────────
// PurchaseHistoryScreen
// What the "Purchase History" row on the Profile tab opens: a pinned white top
// bar above a scrolling list of purchase cards, on the Primary/Fixed page
// background.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../../../commons/widgets/back_top_bar.dart';
import '../../../commons/widgets/fade_slide_in.dart';
import '../../../commons/widgets/figma_text_theme.dart';
import '../../../core/constants/label_keys.dart';
import '../../../core/constants/theme_constants.dart';
import '../../home/widgets/home_content_width.dart';
import '../models/purchase_item.dart';
import '../repositories/data_repository.dart';
import '../widgets/purchase_history_card.dart';

class PurchaseHistoryScreen extends StatelessWidget {
  const PurchaseHistoryScreen({super.key});

  static const PurchaseHistoryRepository _repository =
      PurchaseHistoryRepository();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    // Dark status bar icons over the white top bar (light ones in dark mode,
    // where that bar is dark).
    final overlayStyle = theme.brightness == Brightness.dark
        ? SystemUiOverlayStyle.light
        : SystemUiOverlayStyle.dark;

    return FigmaTextTheme(
      child: AnnotatedRegion<SystemUiOverlayStyle>(
        value: overlayStyle.copyWith(statusBarColor: Colors.transparent),
        child: Scaffold(
          // Sits on Primary/Fixed, not the theme's plain surface.
          backgroundColor: theme.colorScheme.primaryFixed,
          body: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              BackTopBar(title: LabelKeys.purchaseHistoryTitle.tr),
              Expanded(child: _List(purchases: _repository.getPurchases())),
            ],
          ),
        ),
      ),
    );
  }
}

// Figma's "List": 16 padding all round, the cards 14 apart.
class _List extends StatelessWidget {
  const _List({required this.purchases});

  final List<PurchaseItem> purchases;

  @override
  Widget build(BuildContext context) {
    // No bottom bar here, so the list scrolls clear of the system navigation
    // inset instead of ending under it.
    final bottomInset = MediaQuery.viewPaddingOf(context).bottom;

    return SingleChildScrollView(
      child: FadeSlideIn(
        child: HomeContentWidth(
          child: Padding(
            padding: EdgeInsetsDirectional.only(
              start: ThemeConstants.spacing16,
              top: ThemeConstants.spacing16,
              end: ThemeConstants.spacing16,
              bottom: ThemeConstants.spacing16 + bottomInset,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: ThemeConstants.spacing14,
              children: [
                for (final item in purchases) PurchaseHistoryCard(item: item),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
