// ────────────────────────────────────────────────────────────────
// SplashTitle
// The brand name, each letter dropping onto the line it sits on one after
// another (see splash_motion.dart), squashed by its landing.
//
// The whole word is laid out once and each letter is that word clipped to the
// letter's own box, so the letters sit exactly where they do in a plain Text
// (spacing and, in a script whose letters join, the joins), and a title in
// another language drops the same way. Once the last letter is in place the
// word is simply drawn whole.
// ────────────────────────────────────────────────────────────────
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

import 'package:foxora/features/splash/widgets/splash_motion.dart';

class SplashTitle extends StatefulWidget {
  const SplashTitle({
    required this.text,
    required this.style,
    required this.frame,
    super.key,
  });

  final String text;
  final TextStyle style;
  final ValueListenable<SplashFrame> frame;

  @override
  State<SplashTitle> createState() => _SplashTitleState();
}

class _SplashTitleState extends State<SplashTitle> {
  TextPainter? _word;
  List<Rect> _letters = const [];

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _layOut();
  }

  @override
  void didUpdateWidget(SplashTitle oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.text != widget.text || oldWidget.style != widget.style) {
      _layOut();
    }
  }

  void _layOut() {
    final word = TextPainter(
      text: TextSpan(text: widget.text, style: widget.style),
      textDirection: Directionality.of(context),
      textScaler: MediaQuery.textScalerOf(context),
    )..layout();

    // Each letter's box, taller than its ink so the clip never cuts it.
    final letters = <Rect>[];
    var offset = 0;
    for (final letter in widget.text.characters) {
      final boxes = word.getBoxesForSelection(
        TextSelection(baseOffset: offset, extentOffset: offset + letter.length),
        boxHeightStyle: ui.BoxHeightStyle.max,
      );
      offset += letter.length;
      letters.add(
        boxes.isEmpty
            ? Rect.zero
            : boxes
                  .map((box) => box.toRect())
                  .reduce((all, box) => all.expandToInclude(box)),
      );
    }

    _word?.dispose();
    _word = word;
    _letters = letters;
  }

  @override
  void dispose() {
    _word?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final word = _word!;
    return Semantics(
      label: widget.text,
      child: ExcludeSemantics(
        child: CustomPaint(
          size: word.size,
          painter: _TitlePainter(
            frame: widget.frame,
            word: word,
            letters: _letters,
          ),
        ),
      ),
    );
  }
}

class _TitlePainter extends CustomPainter {
  _TitlePainter({
    required this.frame,
    required this.word,
    required this.letters,
  }) : super(repaint: frame);

  final ValueListenable<SplashFrame> frame;
  final TextPainter word;
  final List<Rect> letters;

  // Only its alpha is used, as the strength of a layer.
  static const Color _opaque = Color(
    0xFF000000,
  ); // layer mask: only the alpha is read, never drawn as a color

  @override
  void paint(Canvas canvas, Size size) {
    final current = frame.value;
    if (current.titleSettled(letters.length)) {
      word.paint(canvas, Offset.zero);
      return;
    }

    // Each letter lands on, and is squashed against, the line the word sits on.
    final baseline = word.computeDistanceToActualBaseline(
      TextBaseline.alphabetic,
    );
    for (var i = 0; i < letters.length; i++) {
      final box = letters[i];
      final letter = current.letter(i);
      if (letter.opacity <= 0 || box.isEmpty) continue;

      canvas
        ..save()
        ..translate(box.center.dx, baseline + letter.dy)
        ..scale(letter.scaleX, letter.scaleY)
        ..translate(-box.center.dx, -baseline)
        ..clipRect(box);
      // A letter that is still fading in is drawn into a layer, so the fade
      // is of the whole letter.
      final fading = letter.opacity < 1;
      if (fading) {
        canvas.saveLayer(
          box,
          Paint()..color = _opaque.withValues(alpha: letter.opacity),
        );
      }
      word.paint(canvas, Offset.zero);
      if (fading) canvas.restore();
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(_TitlePainter oldDelegate) =>
      oldDelegate.word != word ||
      oldDelegate.letters != letters ||
      oldDelegate.frame != frame;
}
