// ────────────────────────────────────────────────────────────────
// AppButton
// The app's text buttons, in three sizes:
// - the full-width pill (Figma's 24 / 16 padded pill, title/medium label):
//   `.primary` (brand fill), `.dark` (inverse surface: the main call to
//   action), `.secondary` (light fill, grey outline), `.tonal` (brand
//   container), `.pill` (the plain grey pill: Clear) and `.outlined` (the
//   lowest fill with a dim outline);
// - `.medium`: the 14-radius, 12-padded light button (Continue with Apple);
// - the 8-radius card button (16 / 12 padding, label/large): `.small`
//   (brand container), `.smallOutlined` and `.smallPrimary`, whose corners
//   round further while held.
// Each squeezes while held (AppSpringPress) and takes the pressed fill. A null
// `onPressed` stills the button: the filled calls to action (.primary, .dark,
// .tonal) turn grey, .outlined dims its label, the rest keep their colors.
// `isLoading` swaps the label for a spinner at the same size and blocks taps.
// The variants' colors and sizes are in app_button_style.dart, the label row
// in app_button_content.dart.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_button_content.dart';
import 'package:foxora/commons/widgets/app_button_style.dart';
import 'package:foxora/commons/widgets/app_loader.dart';
import 'package:foxora/commons/widgets/app_spring_press.dart';
import 'package:foxora/commons/widgets/app_tap_target.dart';
import 'package:foxora/utils/extensions/context_extensions.dart';

/// A themed text button with press feedback, a disabled look and a loading
/// state.
class AppButton extends StatelessWidget {
  /// A pill filled with the brand color.
  const AppButton.primary({
    required this.label,
    required this.onPressed,
    super.key,
    this.icon,
    this.leading,
    this.isLoading = false,
    this.expand = true,
    this.labelStyle,
  }) : _variant = AppButtonVariant.primary;

  /// A pill filled with the inverse surface: the screen's main call to action
  /// (Enroll Now, Apply, Login Now).
  const AppButton.dark({
    required this.label,
    required this.onPressed,
    super.key,
    this.icon,
    this.leading,
    this.isLoading = false,
    this.expand = true,
    this.labelStyle,
  }) : _variant = AppButtonVariant.dark;

  /// A light pill with a grey outline, beside a main action (Free Preview,
  /// Logout).
  const AppButton.secondary({
    required this.label,
    required this.onPressed,
    super.key,
    this.icon,
    this.leading,
    this.isLoading = false,
    this.expand = true,
    this.labelStyle,
  }) : _variant = AppButtonVariant.secondary;

  /// A pill in the brand container with a brand label (Skip For Now).
  const AppButton.tonal({
    required this.label,
    required this.onPressed,
    super.key,
    this.icon,
    this.leading,
    this.isLoading = false,
    this.expand = true,
    this.labelStyle,
  }) : _variant = AppButtonVariant.tonal;

  /// The plain grey pill, a quiet action beside a main one (Clear).
  const AppButton.pill({
    required this.label,
    required this.onPressed,
    super.key,
    this.icon,
    this.leading,
    this.isLoading = false,
    this.expand = true,
    this.labelStyle,
  }) : _variant = AppButtonVariant.pill;

  /// A pill on the lowest surface with a dim outline; its label dims while
  /// the button is disabled (Create Now before the form is filled).
  const AppButton.outlined({
    required this.label,
    required this.onPressed,
    super.key,
    this.icon,
    this.leading,
    this.isLoading = false,
    this.expand = true,
    this.labelStyle,
  }) : _variant = AppButtonVariant.outlined;

  /// The 14-radius light button, usually with a [leading] logo (Continue with
  /// Apple / Google).
  const AppButton.medium({
    required this.label,
    required this.onPressed,
    super.key,
    this.icon,
    this.leading,
    this.isLoading = false,
    this.expand = true,
    this.labelStyle,
  }) : _variant = AppButtonVariant.medium;

  /// The 8-radius card button in the brand container (Enroll Now on a course
  /// card, Download Invoice).
  const AppButton.small({
    required this.label,
    required this.onPressed,
    super.key,
    this.icon,
    this.leading,
    this.isLoading = false,
    this.expand = true,
    this.labelStyle,
  }) : _variant = AppButtonVariant.small;

  /// The 8-radius card button on a light fill with a dim outline (Request
  /// Refund, Edit Review).
  const AppButton.smallOutlined({
    required this.label,
    required this.onPressed,
    super.key,
    this.icon,
    this.leading,
    this.isLoading = false,
    this.expand = true,
    this.labelStyle,
  }) : _variant = AppButtonVariant.smallOutlined;

  /// The 8-radius card button filled with the brand color (Claim Now).
  const AppButton.smallPrimary({
    required this.label,
    required this.onPressed,
    super.key,
    this.icon,
    this.leading,
    this.isLoading = false,
    this.expand = true,
    this.labelStyle,
  }) : _variant = AppButtonVariant.smallPrimary;

  /// The translated label.
  final String label;

  /// Called on tap; null disables the button.
  final VoidCallback? onPressed;

  /// An icon asset drawn after the label in the label's color (an arrow, a
  /// download glyph); 20 in a pill, 24 in `.medium`, 18 in a card button.
  final String? icon;

  /// A widget drawn before the label as given, not recolored (a brand logo).
  final Widget? leading;

  /// Shows a spinner in place of the label, keeps the button's size and
  /// blocks taps.
  final bool isLoading;

  /// Whether the button fills the width its parent gives it (wrap it in
  /// `Expanded` inside a `Row`); false hugs the label.
  final bool expand;

  /// The label's base style; null takes the variant's text theme role
  /// (title/medium for a pill, title/small for `.medium`, label/large for a
  /// card button). The variant's color is always applied over it.
  final TextStyle? labelStyle;

  final AppButtonVariant _variant;

  @override
  Widget build(BuildContext context) {
    final enabled = onPressed != null;
    final interactive = enabled && !isLoading;
    final colors = AppButtonColors.resolve(
      context,
      _variant,
      enabled: enabled,
    );
    final size = AppButtonSize.of(_variant);
    final roleStyle = switch (size) {
      AppButtonSize.pill => context.text.titleMedium,
      AppButtonSize.medium => context.text.titleSmall,
      AppButtonSize.small => context.text.labelLarge,
    };
    final style = (labelStyle ?? roleStyle ?? const TextStyle()).copyWith(
      color: colors.foreground,
    );

    final content = AppButtonContent(
      label: label,
      style: style,
      icon: icon,
      iconSize: size.iconSize,
      leading: leading,
      expand: expand,
    );

    final ink = InkWell(
      onTap: interactive ? onPressed : null,
      child: Padding(
        padding: size.padding,
        child: isLoading
            ? Stack(
                alignment: Alignment.center,
                children: [
                  Visibility(
                    visible: false,
                    maintainSize: true,
                    maintainAnimation: true,
                    maintainState: true,
                    child: content,
                  ),
                  AppLoader.inline(color: colors.foreground),
                ],
              )
            : content,
      ),
    );

    final button = AppSpringPress.builder(
      enabled: interactive,
      pressedScale: size.pressScale,
      child: ink,
      builder: (context, pressAmount, ink) => Material(
        color: AppSpringPress.pressedFill(colors.fill, pressAmount),
        // The fill (and a card button's corners) follow the press every
        // frame, so the Material must not ease them on its own as well.
        animationDuration: Duration.zero,
        shape: size.shape(colors.border, pressAmount),
        clipBehavior: Clip.antiAlias,
        child: ink,
      ),
    );

    return Semantics(
      button: true,
      enabled: enabled,
      child: AppTapTarget(
        child: expand
            ? SizedBox(width: double.infinity, child: button)
            : button,
      ),
    );
  }
}
