// ────────────────────────────────────────────────────────────────
// Splash constants
// The splash screen's layout and the timing of its opening sequence (see
// splash_motion.dart). Times are in seconds from the start of the sequence;
// distances are logical pixels.
// ────────────────────────────────────────────────────────────────
import 'dart:math' as math;
import 'dart:ui';

import 'package:flutter/physics.dart';

import '../../../commons/utils/drop_bounce.dart';

// When something starts and when it is done.
typedef SplashSpan = ({double start, double end});

class SplashConstants {
  SplashConstants._();

  // A spring given by how often it swings (hertz) and how quickly the swings
  // die away (damping ratio, under 1 is bouncy).
  static SpringDescription _spring(double hertz, double dampingRatio) {
    final omega = 2 * math.pi * hertz;
    return SpringDescription.withDampingRatio(
      mass: 1,
      stiffness: omega * omega,
      ratio: dampingRatio,
    );
  }

  // ── Layout (Figma) ──
  // The fox mark's own box: its path data is drawn in it at full size.
  static const double markWidth = 97.3222;
  static const double markHeight = 146.534;
  static const double titleGap = 12;

  // ── The whole sequence ──
  static const double duration = 3.0;
  // What the splash looks like once everything has arrived, before it opens
  // into the next screen: shown at once on a phone set to reduce motion.
  static const double restAt = 2.55;
  // How long a phone set to reduce motion shows that before moving on.
  static const Duration reducedMotionHold = Duration(seconds: 3);
  // The most one frame moves the sequence on. A slow first frame (fonts and
  // images loading) would otherwise carry the clock past the whole opening and
  // leave only the end; capped, it plays in slow motion instead.
  static const Duration maxStep = Duration(milliseconds: 34);
  // How long the next screen takes to fade in over the finished splash.
  static const Duration handoffDuration = Duration(milliseconds: 300);

  // ── Glow behind the fox ──
  static const SplashSpan glowRise = (start: 0, end: 0.5);
  static const double glowRadius = 190;
  static const double glowAlpha = 0.30;
  static const double glowStartScale = 0.6;
  // Once there it breathes: its strength swings between base and base + depth.
  static const double glowBreathBase = 0.7;
  static const double glowBreathDepth = 0.3;
  static const double glowBreathSpeed = 3; // radians per second

  // ── Outline traced, then filled ──
  // When each of the five pieces starts to be traced, and how long it takes.
  static const List<double> outlineStarts = [0.40, 0.30, 0.50, 0.60, 0.70];
  static const double outlineSeconds = 0.5;
  static const double outlineWidth = 0.9;
  // The outline gives way to the fill.
  static const SplashSpan outlineFade = (start: 1.2, end: 1.5);

  // The fill rises like liquid, its top a wave that calms as it fills.
  static const SplashSpan fill = (start: 0.95, end: 1.45);
  // How far past the mark the surface starts and ends, so it is never seen
  // half in.
  static const double fillMargin = 12;
  static const double fillWaveHeight = 3.2;
  static const double fillWaveCalm = 0.5;
  static const double fillWaveLength = 0.11; // radians per pixel
  static const double fillWaveSpeed = 14; // radians per second
  static const double fillWaveStep = 6;

  // ── Landing ──
  // The fox crouches (wider and shorter, from its feet), then springs back past
  // upright and settles.
  static const SplashSpan crouch = (start: 1.15, end: 1.4);
  static const double landAt = 1.4;
  static final SpringDescription landSpring = _spring(2.1, 0.28);
  static const double crouchWiden = 0.08;
  static const double crouchShrink = 0.12;

  // The swoosh at the lower right flicks like a tail, turning about the point
  // where it joins the body.
  static const double tailAt = 1.55;
  static const double tailSwing = 17 * math.pi / 180;
  static const double tailDecay = 3.4;
  static const double tailHertz = 2.2;
  static const Offset tailPivot = Offset(47.5, 129.4);

  // ── Title ──
  // Each letter drops onto the line the title sits on, one after another.
  static const double titleAt = 1.45;
  static const double titleStagger = 0.075;
  static final DropBounce titleDrop = DropBounce(
    fall: 76,
    bounces: [10, 3.5],
    gravity: 2250,
    squash: [0.24, 0.06, 0.02],
    squashWiden: 0.58,
    squashSeconds: 0.11,
    fadeSeconds: 0.05,
  );

  // ── Light beam ──
  static const SplashSpan beamSweep = (start: 2.0, end: 2.55);
  static const double beamWidth = 120;
  static const double beamTilt = 18 * math.pi / 180;
  static const double beamAlpha = 0.34;

  // ── Footer ──
  static const SplashSpan footerRise = (start: 2.1, end: 2.5);
  static const double footerRiseDistance = 14;

  // ── Opening into the next screen ──
  // A circle in the next screen's color grows out of the fox until it covers
  // the splash.
  static const SplashSpan reveal = (start: 2.62, end: 3.0);
}
