// ────────────────────────────────────────────────────────────────
// ProfileScreen
// The Profile tab: the brand header with the profile card, the streak /
// rewards cards and the menu cards, closed by the app's version, in one
// scrolling page. HomeShellScreen puts it above the bottom navigation bar.
// Local state: the loaded ProfileContent, whether loading failed, and the id
// of the latest load (a retry drops an older answer).
// ────────────────────────────────────────────────────────────────
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:foxora/commons/widgets/app_content_width.dart';
import 'package:foxora/commons/widgets/app_fade_slide_in.dart';
import 'package:foxora/commons/widgets/app_load_state.dart';
import 'package:foxora/features/profile/models/profile_content.dart';
import 'package:foxora/features/profile/repositories/data_repository.dart';
import 'package:foxora/features/profile/widgets/profile_menu_list.dart';
import 'package:foxora/features/profile/widgets/profile_quick_actions.dart';
import 'package:foxora/features/profile/widgets/profile_top_section.dart';
import 'package:foxora/utils/extensions/context_extensions.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  static const ProfileRepository _repository = ProfileRepository();

  ProfileContent? _content;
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
      final content = await _repository.fetchContent();
      if (!mounted || requestId != _requestId) return;
      setState(() => _content = content);
    } on Object catch (_) {
      if (!mounted || requestId != _requestId) return;
      setState(() => _hasError = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    // White status bar icons over the brand header; theme-following ones over
    // the loader and the error state.
    final hasHeader = _content != null && !_hasError;
    final overlayStyle = hasHeader || context.isDark
        ? SystemUiOverlayStyle.light
        : SystemUiOverlayStyle.dark;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: overlayStyle.copyWith(statusBarColor: Colors.transparent),
      child: AppLoadState<ProfileContent>(
        data: _content,
        hasError: _hasError,
        onRetry: _load,
        builder: (context, content) => ListView(
          // The header draws its brand background behind the status bar and
          // adds that inset itself; ListView's default top padding would
          // double it. The bottom bar takes the navigation inset.
          padding: EdgeInsets.zero,
          children: [
            ProfileTopSection(user: content.user),
            AppFadeSlideIn(
              child: AppContentWidth(
                child: ProfileQuickActions(user: content.user),
              ),
            ),
            AppFadeSlideIn(
              child: AppContentWidth(
                child: ProfileMenuList(sections: content.menuSections),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
