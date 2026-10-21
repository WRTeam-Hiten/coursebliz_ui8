// ────────────────────────────────────────────────────────────────
// AuthLinkText
// A centered sentence with tappable, underlined brand-colored links in it
// ("Don't have an account? Create Account"). The sentence is one translated
// string whose `@name` placeholders mark where each link goes, so a language
// can place them (and the words around them) where its grammar needs.
// Variants: the default prompt (body/small, medium weight) and `.note`
// (body/small, regular weight: the terms line).
// Local state: one tap recognizer per link.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:foxora/utils/extensions/context_extensions.dart';

/// One link in an [AuthLinkText]: its translated label and what a tap does.
typedef AuthLink = ({String label, VoidCallback onTap});

/// A translated sentence with tappable links at its `@name` placeholders.
class AuthLinkText extends StatefulWidget {
  /// A prompt in medium weight.
  const AuthLinkText({required this.sentence, required this.links, super.key})
    : _fontWeight = FontWeight.w500;

  /// A note in regular weight.
  const AuthLinkText.note({
    required this.sentence,
    required this.links,
    super.key,
  }) : _fontWeight = null;

  /// The translated sentence, e.g. `"Don't have an account? @link"`.
  final String sentence;

  /// The link drawn at each placeholder, by name (`link` for `@link`).
  final Map<String, AuthLink> links;

  final FontWeight? _fontWeight;

  @override
  State<AuthLinkText> createState() => _AuthLinkTextState();
}

class _AuthLinkTextState extends State<AuthLinkText> {
  static final RegExp _placeholder = RegExp(r'@(\w+)');

  final Map<String, TapGestureRecognizer> _recognizers = {};

  TapGestureRecognizer _recognizerFor(String name, VoidCallback onTap) =>
      (_recognizers[name] ??= TapGestureRecognizer())..onTap = onTap;

  @override
  void dispose() {
    for (final recognizer in _recognizers.values) {
      recognizer.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final base = context.text.bodySmall?.copyWith(
      fontWeight: widget._fontWeight,
      color: colors.onSurface,
    );
    final linkStyle = base?.copyWith(
      color: colors.primary,
      decoration: TextDecoration.underline,
      decorationColor: colors.primary,
    );

    final spans = <InlineSpan>[];
    var start = 0;
    for (final match in _placeholder.allMatches(widget.sentence)) {
      final link = widget.links[match.group(1)];
      if (link == null) continue;
      if (match.start > start) {
        spans.add(
          TextSpan(text: widget.sentence.substring(start, match.start)),
        );
      }
      spans.add(
        TextSpan(
          text: link.label,
          style: linkStyle,
          recognizer: _recognizerFor(match.group(1)!, link.onTap),
        ),
      );
      start = match.end;
    }
    if (start < widget.sentence.length) {
      spans.add(TextSpan(text: widget.sentence.substring(start)));
    }

    return Text.rich(
      TextSpan(style: base, children: spans),
      textAlign: TextAlign.center,
    );
  }
}
