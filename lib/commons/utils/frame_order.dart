// ────────────────────────────────────────────────────────────────
// FrameOrder
// Tells widgets that are built in the same frame their place in the line, so
// each can start its entrance a step after the one before it. Each call to
// `next` returns 0, 1, 2 ... for the widgets built in the current frame, and
// the count starts again from 0 in the next frame: a widget built on its own
// later (a row scrolled into view) is first in line.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/scheduler.dart';

class FrameOrder {
  int _builtThisFrame = 0;

  int next() {
    if (_builtThisFrame == 0) {
      SchedulerBinding.instance.addPostFrameCallback(
        (_) => _builtThisFrame = 0,
      );
    }
    return _builtThisFrame++;
  }
}
