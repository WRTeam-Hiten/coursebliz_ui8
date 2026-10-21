// ────────────────────────────────────────────────────────────────
// CourseDetailsLayout
// The scrolling page of Course Details and Course Info: the course cover with
// the cards laid over its bottom edge, 12 apart on 16 of padding, each sliding
// in as the page appears. The cover is a square the width of the content, or
// shorter on a short screen.
// Variants:
//   default — the cover with its back button; the page ends above the
//             screen's bottom bar (a Scaffold bottom bar pads for the system
//             navigation inset).
//   .info   — the plain cover under a top bar; with no bottom bar, the page
//             scrolls clear of the system navigation inset itself.
// Local state: none.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_content_width.dart';
import 'package:foxora/commons/widgets/app_fade_slide_in.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/features/course_details/constants/course_details_constants.dart';
import 'package:foxora/features/course_details/widgets/course_details_cover.dart';
import 'package:foxora/utils/screen_size.dart';

enum _CourseDetailsLayoutVariant { details, info }

class CourseDetailsLayout extends StatelessWidget {
  const CourseDetailsLayout({
    required this.imageAsset,
    required this.cards,
    super.key,
  }) : _variant = _CourseDetailsLayoutVariant.details;

  const CourseDetailsLayout.info({
    required this.imageAsset,
    required this.cards,
    super.key,
  }) : _variant = _CourseDetailsLayoutVariant.info;

  // The cover image.
  final String imageAsset;

  // The cards over and under the cover, top to bottom.
  final List<Widget> cards;

  final _CourseDetailsLayoutVariant _variant;

  @override
  Widget build(BuildContext context) {
    final isInfo = _variant == _CourseDetailsLayoutVariant.info;
    final bottomInset = isInfo ? MediaQuery.viewPaddingOf(context).bottom : 0;

    return SingleChildScrollView(
      child: AppContentWidth(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final coverHeight = ScreenSize.coverHeight(
              context,
              constraints.maxWidth,
            );

            return Stack(
              children: [
                if (isInfo)
                  CourseDetailsCover.plain(
                    imageAsset: imageAsset,
                    height: coverHeight,
                  )
                else
                  CourseDetailsCover(
                    imageAsset: imageAsset,
                    height: coverHeight,
                  ),
                Padding(
                  padding: EdgeInsetsDirectional.only(
                    top: coverHeight - CourseDetailsConstants.coverOverlap,
                  ),
                  child: Padding(
                    padding: EdgeInsetsDirectional.only(
                      start: AppSpacing.s4,
                      top: AppSpacing.s4,
                      end: AppSpacing.s4,
                      bottom: AppSpacing.s4 + bottomInset,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      spacing: AppSpacing.s3,
                      children: [
                        for (final card in cards) AppFadeSlideIn(child: card),
                      ],
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
