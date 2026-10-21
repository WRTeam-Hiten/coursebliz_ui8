// ────────────────────────────────────────────────────────────────
// AppScrollBody
// The scrolling body of a standard page (Figma's "List" / "Body"): content
// capped at the tablet width and centered (AppContentWidth), 16 padding all
// round, and the system navigation inset added below so the last item
// scrolls clear of the gesture bar (a page with a sticky bottom bar has no
// inset left here, since the Scaffold hands it to the bar). Default scroll
// physics.
//
// Variants:
// - default: one [child] (a grid, or a Column of cards); the whole content
//   rises and fades in once (AppFadeSlideIn).
// - `.builder`: a lazy list of [itemCount] items [spacing] apart; the whole
//   list rises and fades in once, as the default does. The viewport itself
//   rises inside a clip, so what shows matches the content rising inside it.
// - `.sections`: a short page of [children] cards [spacing] apart, each rising
//   in on its own, one after another, then an optional [footer] that is shown
//   without an entrance. Built at once, so every card's entrance plays as the
//   page opens.
// Local state: none.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_content_width.dart';
import 'package:foxora/commons/widgets/app_fade_slide_in.dart';
import 'package:foxora/commons/widgets/app_gap.dart';
import 'package:foxora/core/theme/app_spacing.dart';

enum _AppScrollBodyVariant { single, builder, sections }

/// The scrolling body of a standard page: tablet-capped, 16 padding, clear of
/// the system navigation inset, with an entrance animation.
class AppScrollBody extends StatelessWidget {
  /// One [child] that rises and fades in as a whole. The child is offered
  /// the content width loosely (a Column stretches to it).
  const AppScrollBody({required Widget this.child, super.key})
    : itemCount = 0,
      itemBuilder = null,
      children = const [],
      footer = null,
      spacing = AppSpacing.s3Half,
      _variant = _AppScrollBodyVariant.single;

  /// A lazy list: [itemBuilder] builds only the items in or near view. Each
  /// item takes the full content width; the list rises and fades in as a
  /// whole.
  const AppScrollBody.builder({
    required this.itemCount,
    required IndexedWidgetBuilder this.itemBuilder,
    super.key,
    this.spacing = AppSpacing.s3Half,
  }) : child = null,
       children = const [],
       footer = null,
       _variant = _AppScrollBodyVariant.builder;

  /// A short page of [children] (cards), each rising in on its own, then
  /// [footer] with no entrance. Each takes the full content width.
  const AppScrollBody.sections({
    required this.children,
    super.key,
    this.spacing = AppSpacing.s3Half,
    this.footer,
  }) : child = null,
       itemCount = 0,
       itemBuilder = null,
       _variant = _AppScrollBodyVariant.sections;

  /// The single content of the default variant.
  final Widget? child;

  /// How many items `.builder` lists.
  final int itemCount;

  /// Builds the item at an index for `.builder`.
  final IndexedWidgetBuilder? itemBuilder;

  /// The cards of `.sections`, top to bottom.
  final List<Widget> children;

  /// Shown after the last of `.sections`' [children], [spacing] below it,
  /// without an entrance (e.g. an end-of-list note).
  final Widget? footer;

  /// The space between items (`.builder`) or sections (`.sections`).
  final double spacing;

  final _AppScrollBodyVariant _variant;

  @override
  Widget build(BuildContext context) {
    // The inset left once a sticky bottom bar has taken its share; read from
    // the view padding so an open keyboard does not shift the end of the list.
    final bottomInset = MediaQuery.viewPaddingOf(context).bottom;

    return switch (_variant) {
      _AppScrollBodyVariant.single => SingleChildScrollView(
        child: AppFadeSlideIn(
          child: _ContentPadding(bottomInset: bottomInset, child: child!),
        ),
      ),
      _AppScrollBodyVariant.builder => ClipRect(
        child: AppFadeSlideIn(
          child: ListView.separated(
            padding: EdgeInsetsDirectional.only(
              top: AppSpacing.s4,
              bottom: AppSpacing.s4 + bottomInset,
            ),
            itemCount: itemCount,
            separatorBuilder: (context, index) => AppGap(spacing),
            itemBuilder: (context, index) =>
                _ListItem(child: itemBuilder!(context, index)),
          ),
        ),
      ),
      _AppScrollBodyVariant.sections => SingleChildScrollView(
        child: _ContentPadding(
          bottomInset: bottomInset,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: spacing,
            children: [
              for (final section in children) AppFadeSlideIn(child: section),
              ?footer,
            ],
          ),
        ),
      ),
    };
  }
}

// The capped, centered content column with 16 round it and the navigation
// inset below.
class _ContentPadding extends StatelessWidget {
  const _ContentPadding({required this.bottomInset, required this.child});

  final double bottomInset;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return AppContentWidth(
      child: Padding(
        padding: EdgeInsetsDirectional.only(
          start: AppSpacing.s4,
          top: AppSpacing.s4,
          end: AppSpacing.s4,
          bottom: AppSpacing.s4 + bottomInset,
        ),
        child: child,
      ),
    );
  }
}

// One lazy-list item: as wide as the capped content column, minus 16 a side.
class _ListItem extends StatelessWidget {
  const _ListItem({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return AppContentWidth(
      child: SizedBox(
        width: double.infinity,
        child: Padding(
          padding: const EdgeInsetsDirectional.symmetric(
            horizontal: AppSpacing.s4,
          ),
          child: child,
        ),
      ),
    );
  }
}
