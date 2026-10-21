// ────────────────────────────────────────────────────────────────
// AppTextField
// Figma's "Input Field": an optional label, then a 12-radius box (at least
// 48 high, 14 / 12 padding) holding the prefix icon, the text and the suffix
// (an icon, or the show/hide toggle of a password), 12 apart; under it the
// validator's message, which also outlines the box in the error color. The
// box grows with the text size.
// The field takes part in the surrounding Form: [validator] runs on the
// controller's text. Its icons are on-surface once it holds text and
// on-surface-variant while it is empty.
// Variants: the default sits on a card (low fill, lowest while focused, dim
// outline); `.sheet` sits on a bottom sheet (lowest fill, outline color).
// Local state: focus, the controller's text and the password visibility.
// The box is AppTextFieldBox, the show/hide eye AppTextFieldVisibilityToggle.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:foxora/commons/widgets/app_text_field_box.dart';
import 'package:foxora/commons/widgets/app_text_field_visibility_toggle.dart';
import 'package:foxora/core/theme/app_spacing.dart';
import 'package:foxora/utils/extensions/context_extensions.dart';

/// Builds a field icon in the color the field picks for its state, e.g.
/// `(color) => AppInputEmailIcon(color: color)`.
typedef AppTextFieldIconBuilder = Widget Function(Color color);

enum _AppTextFieldVariant { card, sheet }

/// A themed, validated text input with icons and an error line.
class AppTextField extends StatefulWidget {
  /// A field on a card: the low fill (the lowest while focused) and a dim
  /// outline (the sign-in and create-account forms).
  const AppTextField({
    super.key,
    this.controller,
    this.focusNode,
    this.label,
    this.hint,
    this.prefixIcon,
    this.suffixIcon,
    this.obscureText = false,
    this.validator,
    this.keyboardType,
    this.textInputAction,
    this.autofillHints,
    this.onFieldSubmitted,
    this.onChanged,
    this.enabled = true,
  }) : _variant = _AppTextFieldVariant.card;

  /// A field on a bottom sheet: always the lowest fill, outlined in the
  /// outline color (the forgot-password sheet).
  const AppTextField.sheet({
    super.key,
    this.controller,
    this.focusNode,
    this.label,
    this.hint,
    this.prefixIcon,
    this.suffixIcon,
    this.obscureText = false,
    this.validator,
    this.keyboardType,
    this.textInputAction,
    this.autofillHints,
    this.onFieldSubmitted,
    this.onChanged,
    this.enabled = true,
  }) : _variant = _AppTextFieldVariant.sheet;

  /// The text being edited; null lets the field keep its own.
  final TextEditingController? controller;

  /// The field's focus node; null lets the field keep its own.
  final FocusNode? focusNode;

  /// A translated label drawn above the box; null draws none.
  final String? label;

  /// The translated hint shown while the field is empty.
  final String? hint;

  /// The icon at the start of the box.
  final AppTextFieldIconBuilder? prefixIcon;

  /// The icon at the end of the box; ignored when [obscureText] is set, which
  /// puts the show/hide toggle there.
  final AppTextFieldIconBuilder? suffixIcon;

  /// Hides the text (a password) and adds a show/hide toggle.
  final bool obscureText;

  /// Checks the controller's text; returns the translated message to show,
  /// or null when it is valid.
  final FormFieldValidator<String>? validator;

  /// The keyboard to show.
  final TextInputType? keyboardType;

  /// The keyboard's action button.
  final TextInputAction? textInputAction;

  /// Autofill hints, e.g. `[AutofillHints.email]`.
  final Iterable<String>? autofillHints;

  /// Called when the keyboard's action button is pressed.
  final ValueChanged<String>? onFieldSubmitted;

  /// Called whenever the text changes.
  final ValueChanged<String>? onChanged;

  /// Whether the field can be edited.
  final bool enabled;

  final _AppTextFieldVariant _variant;

  @override
  State<AppTextField> createState() => _AppTextFieldState();
}

class _AppTextFieldState extends State<AppTextField> {
  final _fieldKey = GlobalKey<FormFieldState<String>>();
  TextEditingController? _ownController;
  FocusNode? _ownFocusNode;
  late bool _obscured = widget.obscureText;

  TextEditingController get _controller =>
      widget.controller ?? (_ownController ??= TextEditingController());

  FocusNode get _focusNode =>
      widget.focusNode ?? (_ownFocusNode ??= FocusNode());

  @override
  void initState() {
    super.initState();
    _controller.addListener(_onTextChange);
    _focusNode.addListener(_onFocusChange);
  }

  @override
  void didUpdateWidget(AppTextField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller != widget.controller) {
      (oldWidget.controller ?? _ownController)?.removeListener(_onTextChange);
      _controller.addListener(_onTextChange);
    }
    if (oldWidget.focusNode != widget.focusNode) {
      (oldWidget.focusNode ?? _ownFocusNode)?.removeListener(_onFocusChange);
      _focusNode.addListener(_onFocusChange);
    }
    if (oldWidget.obscureText != widget.obscureText) {
      _obscured = widget.obscureText;
    }
  }

  // Tells the Form the value changed (so it re-validates as its mode asks)
  // and redraws the icons, which follow whether the field is empty.
  void _onTextChange() {
    _fieldKey.currentState?.didChange(_controller.text);
    setState(() {});
  }

  void _onFocusChange() => setState(() {});

  @override
  void dispose() {
    _controller.removeListener(_onTextChange);
    _focusNode.removeListener(_onFocusChange);
    _ownController?.dispose();
    _ownFocusNode?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final text = context.text;
    final isFocused = _focusNode.hasFocus;
    // Figma: icons are on-surface once the field has a value, on-surface-var
    // while it is still empty.
    final iconColor = _controller.text.isEmpty
        ? colors.onSurfaceVariant
        : colors.onSurface;
    final prefixIcon = widget.prefixIcon;
    final suffixIcon = widget.suffixIcon;
    final label = widget.label;
    final (fill, idleBorder) = switch (widget._variant) {
      _AppTextFieldVariant.card => (
        isFocused ? colors.surfaceContainerLowest : colors.surfaceContainerLow,
        context.appColors.outlineDim,
      ),
      _AppTextFieldVariant.sheet => (
        colors.surfaceContainerLowest,
        colors.outline,
      ),
    };

    return FormField<String>(
      key: _fieldKey,
      initialValue: _controller.text,
      enabled: widget.enabled,
      validator: (_) => widget.validator?.call(_controller.text),
      builder: (field) {
        final errorText = field.errorText;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (label != null)
              Padding(
                padding: const EdgeInsetsDirectional.only(
                  bottom: AppSpacing.s2,
                ),
                child: Text(
                  label,
                  style: text.labelLarge?.copyWith(color: colors.onSurface),
                ),
              ),
            AppTextFieldBox(
              fill: fill,
              borderColor: errorText != null
                  ? colors.error
                  : isFocused
                  ? colors.primary
                  : idleBorder,
              child: Row(
                spacing: AppSpacing.s3,
                children: [
                  ?prefixIcon?.call(iconColor),
                  Expanded(
                    child: TextField(
                      controller: _controller,
                      focusNode: _focusNode,
                      enabled: widget.enabled,
                      obscureText: _obscured,
                      keyboardType: widget.keyboardType,
                      textInputAction: widget.textInputAction,
                      autofillHints: widget.autofillHints,
                      onSubmitted: widget.onFieldSubmitted,
                      onChanged: widget.onChanged,
                      style: text.labelLarge?.copyWith(color: colors.onSurface),
                      decoration: InputDecoration.collapsed(
                        hintText: widget.hint ?? '',
                        hintStyle: text.labelLarge?.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                    ),
                  ),
                  if (widget.obscureText)
                    AppTextFieldVisibilityToggle(
                      obscured: _obscured,
                      color: iconColor,
                      onTap: () => setState(() => _obscured = !_obscured),
                    )
                  else
                    ?suffixIcon?.call(iconColor),
                ],
              ),
            ),
            if (errorText != null)
              Padding(
                padding: const EdgeInsetsDirectional.only(
                  start: AppSpacing.s3Half,
                  top: AppSpacing.s1,
                ),
                child: Text(
                  errorText,
                  style: text.bodySmall?.copyWith(color: colors.error),
                ),
              ),
          ],
        );
      },
    );
  }
}
