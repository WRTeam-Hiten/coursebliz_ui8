// ────────────────────────────────────────────────────────────────
// AllCategoriesScreen
// What Home's "View All" under "Start your learning" opens: a pinned white
// top bar above a scrolling list of category cards, on the Primary/Fixed
// page background.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../commons/widgets/fade_slide_in.dart';
import '../../../commons/widgets/figma_text_theme.dart';
import '../../../core/constants/theme_constants.dart';
import '../../home/widgets/home_content_width.dart';
import '../models/all_category.dart';
import '../repositories/data_repository.dart';
import '../widgets/all_categories_item.dart';
import '../widgets/all_categories_top_section.dart';

class AllCategoriesScreen extends StatelessWidget {
  const AllCategoriesScreen({super.key});

  static const AllCategoriesRepository _repository = AllCategoriesRepository();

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
              const AllCategoriesTopSection(),
              Expanded(child: _List(categories: _repository.getCategories())),
            ],
          ),
        ),
      ),
    );
  }
}

// Figma's "List": 16 padding all round, cards 12 apart.
class _List extends StatelessWidget {
  const _List({required this.categories});

  final List<AllCategory> categories;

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
              spacing: ThemeConstants.spacing12,
              children: [
                for (final category in categories)
                  AllCategoriesItem(category: category),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
