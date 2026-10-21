// ────────────────────────────────────────────────────────────────
// AuthScaffold
// The shell of the sign-in screens, on Primary/Fixed and drawn in the
// platform font (AppPlatformTextTheme): the logo strip, then [card], then
// [footer], 16 in from the safe area and capped at the tablet width. A tap
// outside a field closes the keyboard.
// On a short screen (a phone on its side) there is no height for the logo
// above the card: the logo takes the left half and the card scrolls on its
// own in the right half.
// Variants:
// - default (Login): the footer button sits at the foot of the screen while
//   there is room and scrolls on under the card once the keyboard takes it;
//   on a short screen it sits under the logo.
// - `.pinned` (Reset Link Sent): the footer button stays pinned at the foot
//   and the logo and card scroll above it, 12 apart; [leading] (a back button)
//   floats over the top start corner.
// - `.note` (Create Account): the footer is a note kept 24 clear of the card
//   and of the foot of the screen; on a short screen it follows the card.
// Local state: none.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_auth_logo.dart';
import 'package:foxora/commons/widgets/app_content_width.dart';
import 'package:foxora/commons/widgets/app_gap.dart';
import 'package:foxora/commons/widgets/app_platform_text_theme.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/utils/extensions/context_extensions.dart';
import 'package:foxora/utils/screen_size.dart';

enum _AuthScaffoldVariant { scrolling, pinned, note }

/// The page shell of the sign-in screens: logo, card and footer.
class AuthScaffold extends StatelessWidget {
  /// A footer button that scrolls on under the card when room runs out.
  const AuthScaffold({required this.card, required this.footer, super.key})
    : leading = null,
      _variant = _AuthScaffoldVariant.scrolling;

  /// A footer button pinned to the foot, with an optional floating [leading].
  const AuthScaffold.pinned({
    required this.card,
    required this.footer,
    super.key,
    this.leading,
  }) : _variant = _AuthScaffoldVariant.pinned;

  /// A footer note kept 24 clear of the card and of the screen's foot.
  const AuthScaffold.note({required this.card, required this.footer, super.key})
    : leading = null,
      _variant = _AuthScaffoldVariant.note;

  /// The white card (an AuthCard).
  final Widget card;

  /// The button or note under the card.
  final Widget footer;

  /// Drawn over the top start corner (a back button); `.pinned` only.
  final Widget? leading;

  final _AuthScaffoldVariant _variant;

  static const EdgeInsetsDirectional _padding = EdgeInsetsDirectional.all(
    AppSpacing.s4,
  );

  @override
  Widget build(BuildContext context) {
    final logo = AppAuthLogo(color: context.colors.onSurface);
    final leading = this.leading;
    final body = ScreenSize.isShort(context)
        ? _ShortLayout(
            logo: logo,
            card: card,
            footer: footer,
            isFooterUnderCard: _variant == _AuthScaffoldVariant.note,
          )
        : switch (_variant) {
            _AuthScaffoldVariant.pinned => _PinnedLayout(
              logo: logo,
              card: card,
              footer: footer,
            ),
            _AuthScaffoldVariant.scrolling => _ScrollingLayout(
              logo: logo,
              card: card,
              footer: footer,
            ),
            _AuthScaffoldVariant.note => _ScrollingLayout(
              logo: logo,
              card: card,
              footer: Padding(
                padding: const EdgeInsetsDirectional.symmetric(
                  vertical: AppSpacing.s6,
                ),
                child: footer,
              ),
            ),
          };

    return AppPlatformTextTheme(
      child: Scaffold(
        backgroundColor: context.colors.primaryFixed,
        body: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: context.hideKeyboard,
          child: SafeArea(
            child: AppContentWidth(
              child: leading == null
                  ? body
                  : Stack(
                      children: [
                        body,
                        PositionedDirectional(
                          top: AppSpacing.s4,
                          start: AppSpacing.s4,
                          child: leading,
                        ),
                      ],
                    ),
            ),
          ),
        ),
      ),
    );
  }
}

// Logo and card scroll together; the footer sits at the foot while there is
// room and scrolls on under the card once there is not.
class _ScrollingLayout extends StatelessWidget {
  const _ScrollingLayout({
    required this.logo,
    required this.card,
    required this.footer,
  });

  final Widget logo;
  final Widget card;
  final Widget footer;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) => SingleChildScrollView(
        padding: AuthScaffold._padding,
        child: ConstrainedBox(
          constraints: BoxConstraints(
            minHeight: constraints.maxHeight - AuthScaffold._padding.vertical,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [logo, card],
              ),
              footer,
            ],
          ),
        ),
      ),
    );
  }
}

// Logo and card scroll above a footer pinned to the foot.
class _PinnedLayout extends StatelessWidget {
  const _PinnedLayout({
    required this.logo,
    required this.card,
    required this.footer,
  });

  final Widget logo;
  final Widget card;
  final Widget footer;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: AuthScaffold._padding,
      child: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [logo, const AppGap.s3(), card],
              ),
            ),
          ),
          footer,
        ],
      ),
    );
  }
}

// A short screen: the logo on the left, the card scrolling on the right. The
// footer sits under the logo, or under the card when [isFooterUnderCard].
class _ShortLayout extends StatelessWidget {
  const _ShortLayout({
    required this.logo,
    required this.card,
    required this.footer,
    required this.isFooterUnderCard,
  });

  final Widget logo;
  final Widget card;
  final Widget footer;
  final bool isFooterUnderCard;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: AuthScaffold._padding,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.s4,
        children: [
          Expanded(
            child: isFooterUnderCard
                ? Center(child: logo)
                : Column(
                    children: [
                      Expanded(child: Center(child: logo)),
                      footer,
                    ],
                  ),
          ),
          Expanded(
            child: SingleChildScrollView(
              child: isFooterUnderCard
                  ? Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      spacing: AppSpacing.s6,
                      children: [card, footer],
                    )
                  : card,
            ),
          ),
        ],
      ),
    );
  }
}
