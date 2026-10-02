// ────────────────────────────────────────────────────────────────
// AllInstructorsScreen
// What Home's "View All" under "Our Top Instructors" opens: a pinned white
// top bar above a scrolling list of instructor cards, on the Primary/Fixed
// page background.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../commons/widgets/fade_slide_in.dart';
import '../../../commons/widgets/figma_text_theme.dart';
import '../../../core/constants/theme_constants.dart';
import '../../home/widgets/home_content_width.dart';
import '../models/all_instructor.dart';
import '../repositories/data_repository.dart';
import '../widgets/all_instructors_card.dart';
import '../widgets/all_instructors_top_section.dart';

class AllInstructorsScreen extends StatelessWidget {
  const AllInstructorsScreen({super.key});

  static const AllInstructorsRepository _repository =
      AllInstructorsRepository();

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
              const AllInstructorsTopSection(),
              Expanded(child: _List(instructors: _repository.getInstructors())),
            ],
          ),
        ),
      ),
    );
  }
}

// Figma's "List": 16 padding all round, cards 14 apart.
class _List extends StatelessWidget {
  const _List({required this.instructors});

  final List<AllInstructor> instructors;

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
                for (final instructor in instructors)
                  AllInstructorsCard(instructor: instructor),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
