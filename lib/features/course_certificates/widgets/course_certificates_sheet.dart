// ────────────────────────────────────────────────────────────────
// CourseCertificatesSheet
// The bottom sheet the Course Info tab's "Course Certificates" row opens.
// Layout: heading ("Get Certificates" and a close button) → the certificate
// preview (it scrolls when a short screen leaves it too little room) → the
// "Complete Lesson to Unlock" pill on its own bar at the foot, grayed out and
// disabled (no taps, read as a disabled button) until the lessons are done.
// The sheet is white, 24 round at the top and as high as its content (Figma's
// frame is 416), plus the system navigation inset, which the bottom bar's own
// background covers. AppSheetFrame is not used: its heading has a subtitle
// line and its frame a fixed height, and this sheet has neither.
// Local state: the loaded certificate, the error flag and the id of the
// latest load.
// ────────────────────────────────────────────────────────────────
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_bottom_sheet.dart';
import 'package:foxora/commons/widgets/app_certificate.dart';
import 'package:foxora/commons/widgets/app_content_width.dart';
import 'package:foxora/commons/widgets/app_load_state.dart';
import 'package:foxora/commons/widgets/app_pill_button.dart';
import 'package:foxora/commons/widgets/app_sheet_bottom_action.dart';
import 'package:foxora/commons/widgets/app_sheet_close_button.dart';
import 'package:foxora/core/constants/app_strings.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/features/course_certificates/models/course_certificate.dart';
import 'package:foxora/features/course_certificates/repositories/data_repository.dart';
import 'package:get/get.dart';

class CourseCertificatesSheet extends StatefulWidget {
  const CourseCertificatesSheet({super.key});

  /// Shows the sheet; completes when it is closed.
  static Future<void> show() {
    return AppBottomSheet.show<void>(const CourseCertificatesSheet());
  }

  @override
  State<CourseCertificatesSheet> createState() =>
      _CourseCertificatesSheetState();
}

class _CourseCertificatesSheetState extends State<CourseCertificatesSheet> {
  static const CourseCertificatesRepository _repository =
      CourseCertificatesRepository();

  // The preview's height: the 220 certificate with 16 above and below. The
  // loader and the error take the same room, so the sheet keeps its height.
  static const double _bodyHeight = 252;

  CourseCertificate? _certificate;
  bool _hasError = false;
  int _requestId = 0;

  @override
  void initState() {
    super.initState();
    unawaited(_load());
  }

  Future<void> _load() async {
    final requestId = ++_requestId;
    if (_hasError) setState(() => _hasError = false);
    try {
      final certificate = await _repository.fetchCertificate();
      if (!mounted || requestId != _requestId) return;
      setState(() => _certificate = certificate);
    } on Exception {
      if (!mounted || requestId != _requestId) return;
      setState(() => _hasError = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AppContentWidth(
      shrinkWrapHeight: true,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surfaceBright,
          borderRadius: const BorderRadius.vertical(
            top: Radius.circular(AppRadius.xxl),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const _Heading(),
            Flexible(
              child: SizedBox(
                height: _bodyHeight,
                child: AppLoadState<CourseCertificate>(
                  data: _certificate,
                  hasError: _hasError,
                  onRetry: () => unawaited(_load()),
                  builder: (context, certificate) => SingleChildScrollView(
                    padding: const EdgeInsetsDirectional.all(AppSpacing.s4),
                    child: AppCertificate(title: certificate.title),
                  ),
                ),
              ),
            ),
            const _BottomAction(),
          ],
        ),
      ),
    );
  }
}

// Figma's "Heading Bottomsheet": 16 padding, the title and the close button 10
// apart. The title is centered in a box at least 48 high beside the 34 close
// button, which sits at the top; large text grows the box.
class _Heading extends StatelessWidget {
  const _Heading();

  static const double _titleMinHeight = 48;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsetsDirectional.all(AppSpacing.s4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: AppSpacing.s2Half,
        children: [
          Expanded(
            child: ConstrainedBox(
              constraints: const BoxConstraints(minHeight: _titleMinHeight),
              child: Align(
                alignment: AlignmentDirectional.centerStart,
                child: Text(
                  AppStrings.courseCertificatesTitle.tr,
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: theme.colorScheme.onSurface,
                  ),
                ),
              ),
            ),
          ),
          const AppSheetCloseButton(),
        ],
      ),
    );
  }
}

// Figma's "Bottom Action": the "Complete Lesson to Unlock" pill, grayed out as
// in Figma. It is disabled: it takes no taps and reads as a disabled button.
class _BottomAction extends StatelessWidget {
  const _BottomAction();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return AppSheetBottomAction(
      child: Semantics(
        button: true,
        enabled: false,
        child: AppPillButton(
          label: AppStrings.courseCertificatesUnlock.tr,
          color: colorScheme.surfaceDim,
          labelColor: colorScheme.onSurfaceVariant,
        ),
      ),
    );
  }
}
