// ────────────────────────────────────────────────────────────────
// ResourcesScreen
// What the "Resources" row on My Course's Course Info tab opens: a pinned
// white top bar above a scrolling page of one card per chapter (its files) and
// the "Great Going Champ" footer, on the Primary/Fixed page background.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../../../commons/widgets/fade_slide_in.dart';
import '../../../commons/widgets/figma_text_theme.dart';
import '../../../core/constants/label_keys.dart';
import '../../../core/constants/theme_constants.dart';
import '../../home/widgets/home_content_width.dart';
import '../../my_course/widgets/my_course_footer.dart';
import '../models/resources_chapter.dart';
import '../repositories/data_repository.dart';
import '../widgets/resources_chapter_card.dart';
import '../widgets/resources_top_section.dart';

class ResourcesScreen extends StatelessWidget {
  const ResourcesScreen({super.key});

  static const ResourcesRepository _repository = ResourcesRepository();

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
              const ResourcesTopSection(),
              Expanded(child: _Body(chapters: _repository.getChapters())),
            ],
          ),
        ),
      ),
    );
  }
}

// Figma's "Body": 16 padding all round, the cards and footer 14 apart.
class _Body extends StatelessWidget {
  const _Body({required this.chapters});

  final List<ResourcesChapter> chapters;

  @override
  Widget build(BuildContext context) {
    // No bottom bar here, so the page scrolls clear of the system navigation
    // inset instead of ending under it.
    final bottomInset = MediaQuery.viewPaddingOf(context).bottom;

    return SingleChildScrollView(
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
              for (final chapter in chapters)
                FadeSlideIn(child: ResourcesChapterCard(chapter: chapter)),
              MyCourseFooter(label: LabelKeys.resourcesFooter.tr),
            ],
          ),
        ),
      ),
    );
  }
}
