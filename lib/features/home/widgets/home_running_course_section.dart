// ────────────────────────────────────────────────────────────────
// HomeRunningCourseSection
// Gray panel: "Keep it Up" heading (no View All) > the in-progress
// course card (thumbnail/stats, 2 chapters, Start Learning)
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/label_keys.dart';
import '../../../core/theme/app_color_extension.dart';
import 'home_style.dart';

class HomeRunningCourseSection extends StatelessWidget {
  const HomeRunningCourseSection({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = homeColorScheme(context);

    return ColoredBox(
      color: colorScheme.surfaceContainerLow,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            HomeSectionHeading(
              title: LabelKeys.homeKeepItUp.tr,
              showViewAll: false,
            ),
            const SizedBox(height: 14),
            const _RunningCourseCard(),
          ],
        ),
      ),
    );
  }
}

class _RunningCourseCard extends StatelessWidget {
  const _RunningCourseCard();

  @override
  Widget build(BuildContext context) {
    final colorScheme = homeColorScheme(context);
    final outlineDim = context.appColorExtension.outlineDim;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // ── Info ──
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(
                  'assets/images/home_running_course.png',
                  width: 60,
                  height: 60,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      LabelKeys.homeCourseIllustrations.tr,
                      style: HomeTextStyles.titleSmall.copyWith(
                        color: colorScheme.onSurface,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        const HomeSvgIcon(
                          'assets/images/home_book.svg',
                          size: 16,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          LabelKeys.homeChaptersProgress.trParams({
                            'current': '2',
                            'total': '4',
                          }),
                          style: HomeTextStyles.labelMedium.copyWith(
                            color: colorScheme.onSurface,
                          ),
                        ),
                        const SizedBox(width: 12),
                        SizedBox(
                          width: 1,
                          height: 16,
                          child: ColoredBox(color: outlineDim),
                        ),
                        const SizedBox(width: 12),
                        const HomeSvgIcon(
                          'assets/images/home_small_timer.svg',
                          size: 16,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          LabelKeys.homeHoursLeft.trParams({'count': '21'}),
                          style: HomeTextStyles.labelMedium.copyWith(
                            color: colorScheme.onSurface,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          SizedBox(height: 0.5, child: ColoredBox(color: outlineDim)),
          const SizedBox(height: 16),
          // ── Chapters ──
          Column(
            children: [
              _ChapterRow(
                active: true,
                title: LabelKeys.homeChapterHaptics.tr,
                lectures: 12,
                assessments: 3,
              ),
              const _ProgressConnector(),
              _ChapterRow(
                active: false,
                title: LabelKeys.homeChapterMotion.tr,
                lectures: 7,
                assessments: 3,
              ),
            ],
          ),
          const SizedBox(height: 16),
          SizedBox(height: 0.5, child: ColoredBox(color: outlineDim)),
          const SizedBox(height: 16),
          // ── Start Learning ──
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                LabelKeys.homeStartLearning.tr,
                style: HomeTextStyles.labelLarge.copyWith(
                  color: colorScheme.onSurface,
                ),
              ),
              const SizedBox(width: 10),
              const HomeSvgIcon(
                'assets/images/home_start_learning_arrow.svg',
                size: 18,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ChapterRow extends StatelessWidget {
  const _ChapterRow({
    required this.active,
    required this.title,
    required this.lectures,
    required this.assessments,
  });

  final bool active;
  final String title;
  final int lectures;
  final int assessments;

  @override
  Widget build(BuildContext context) {
    final colorScheme = homeColorScheme(context);
    final outlineDim = context.appColorExtension.outlineDim;
    final statStyle = HomeTextStyles.labelMedium.copyWith(
      color: colorScheme.onSurfaceVariant,
    );

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        HomeSvgIcon(
          active
              ? 'assets/images/home_status_active.svg'
              : 'assets/images/home_status_idle.svg',
          size: 24,
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: HomeTextStyles.titleSmall.copyWith(
                  color: colorScheme.onSurface,
                ),
              ),
              const SizedBox(height: 6),
              Row(
                children: [
                  Text(
                    LabelKeys.homeLecturesCount.trParams({
                      'count': '$lectures',
                    }),
                    style: statStyle,
                  ),
                  const SizedBox(width: 10),
                  SizedBox(
                    width: 1,
                    height: 16,
                    child: ColoredBox(color: outlineDim),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    LabelKeys.homeAssessmentCount.trParams({
                      'count': '$assessments',
                    }),
                    style: statStyle,
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(width: 12),
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: active
                ? colorScheme.primary
                : colorScheme.surfaceContainerLow,
            shape: BoxShape.circle,
          ),
          child: HomeSvgIcon(
            active
                ? 'assets/images/home_chapter_play.svg'
                : 'assets/images/home_chapter_locked.svg',
            size: 18,
          ),
        ),
      ],
    );
  }
}

// The dashed vertical connector + horizontal rule between the two chapter
// rows (Figma: 5 short primary-colored bars beside a hairline divider).
class _ProgressConnector extends StatelessWidget {
  const _ProgressConnector();

  @override
  Widget build(BuildContext context) {
    final colorScheme = homeColorScheme(context);
    final outlineDim = context.appColorExtension.outlineDim;

    return SizedBox(
      height: 32,
      child: Row(
        children: [
          SizedBox(
            width: 24,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                for (var i = 0; i < 5; i++)
                  Container(
                    width: 2,
                    height: 4.8,
                    decoration: BoxDecoration(
                      color: colorScheme.primary,
                      borderRadius: BorderRadius.circular(1),
                    ),
                  ),
              ],
            ),
          ),
          Expanded(
            child: SizedBox(height: 0.5, child: ColoredBox(color: outlineDim)),
          ),
        ],
      ),
    );
  }
}
