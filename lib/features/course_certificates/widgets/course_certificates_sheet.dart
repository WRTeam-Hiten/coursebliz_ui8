// ────────────────────────────────────────────────────────────────
// CourseCertificatesSheet
// Figma's "Chapter Details" bottom sheet, opened by the Course Info tab's
// "Course Certificates" row: a heading ("Get Certificates" and a close button)
// over the certificate preview, and the disabled "Complete Lesson to Unlock"
// pill on its own bar at the foot, which sends you back to the lessons by
// closing the sheet. The preview is Course Details' (the same Figma component).
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../commons/widgets/spring_bottom_sheet.dart';
import '../../../commons/widgets/figma_text_theme.dart';
import '../../../commons/widgets/sheet_bottom_action.dart';
import '../../../commons/widgets/sheet_close_button.dart';
import '../../../core/constants/label_keys.dart';
import '../../../core/constants/theme_constants.dart';
import '../../course_details/widgets/course_details_certificate.dart';
import '../../course_details/widgets/course_details_pill.dart';
import '../../home/widgets/home_content_width.dart';
import '../constants/course_certificates_constants.dart';
import '../models/course_certificate.dart';
import '../repositories/data_repository.dart';

class CourseCertificatesSheet extends StatelessWidget {
  const CourseCertificatesSheet({super.key});

  static const CourseCertificatesRepository _repository =
      CourseCertificatesRepository();

  static void show() {
    SpringBottomSheet.show(const CourseCertificatesSheet());
  }

  @override
  Widget build(BuildContext context) {
    // The sheet is built under the route, outside the screen's own text theme.
    return FigmaTextTheme(
      child: HomeContentWidth(
        shrinkWrapHeight: true,
        child: _Frame(certificate: _repository.getCertificate()),
      ),
    );
  }
}

// The white sheet, 24 round at the top, as high as its content (Figma's frame
// is 416) plus the system navigation inset, which the bottom bar's own
// background covers. The preview scrolls when a short screen leaves it too
// little room.
class _Frame extends StatelessWidget {
  const _Frame({required this.certificate});

  final CourseCertificate certificate;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceBright,
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(ThemeConstants.radius24),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const _Heading(),
          Flexible(
            child: SingleChildScrollView(
              padding: const EdgeInsetsDirectional.all(
                ThemeConstants.spacing16,
              ),
              child: CourseDetailsCertificate(title: certificate.title),
            ),
          ),
          const _BottomAction(),
        ],
      ),
    );
  }
}

// Figma's "Heading Bottomsheet": 16 padding, the title and the close button 10
// apart. The title is centered in the 48 box beside the 34 close button, which
// sits at the top.
class _Heading extends StatelessWidget {
  const _Heading();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SizedBox(
      height: CourseCertificatesConstants.headingHeight,
      child: Padding(
        padding: const EdgeInsetsDirectional.all(ThemeConstants.spacing16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: ThemeConstants.spacing10,
          children: [
            Expanded(
              child: Align(
                alignment: AlignmentDirectional.centerStart,
                child: Text(
                  LabelKeys.courseCertificatesTitle.tr,
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: theme.colorScheme.onSurface,
                  ),
                ),
              ),
            ),
            const SheetCloseButton(),
          ],
        ),
      ),
    );
  }
}

// Figma's "Bottom Action": the "Complete Lesson to Unlock" pill, grayed out as
// in Figma.
class _BottomAction extends StatelessWidget {
  const _BottomAction();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return SheetBottomAction(
      child: CourseDetailsPill(
        label: LabelKeys.courseCertificatesUnlock.tr,
        color: colorScheme.surfaceDim,
        labelColor: colorScheme.onSurfaceVariant,
        onTap: Get.back,
      ),
    );
  }
}
