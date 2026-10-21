import 'package:flutter/material.dart';

/// LAYER 0 — Raw palette.
///
/// This is the ONLY file allowed to contain a raw `Color(0x...)` literal.
/// Every value here comes straight from the Figma tokens export.
///
/// Structure: each color family is a tonal scale from 0 (black) to 100
/// (white) in steps of 10. Tone 50 is the family's main/seed color.
///
/// [AppPalette] holds the families shared by every brand (Neutral, Success,
/// Warning, Error). [AppPaletteDefault], [AppPaletteBoby] and [AppPaletteMuny]
/// each hold one brand's Primary + Secondary scale — these are the only
/// families that change when the app's brand/theme is switched.
///
/// Nothing outside `core/theme/` should ever import this file. Layer 1
/// (`app_color_scheme.dart`) and Layer 2 (`app_colors_extension.dart`) read from
/// it and expose semantic roles; widgets read from those, never from here.
class AppPalette {
  AppPalette._();

  // ── neutral (surfaces, outlines, text) ──
  static const Color neutral0 = Color(0xFF000000);
  static const Color neutral10 = Color(0xFF0A0A0A);
  static const Color neutral20 = Color(0xFF1B1B1B);
  static const Color neutral30 = Color(0xFF353535);
  static const Color neutral40 = Color(0xFF5A5A5A);
  static const Color neutral50 = Color(0xFF808080);
  static const Color neutral60 = Color(0xFFA6A6A6);
  static const Color neutral70 = Color(0xFFCACACA);
  static const Color neutral80 = Color(0xFFE4E4E4);
  static const Color neutral90 = Color(0xFFF5F5F5);
  static const Color neutral100 = Color(0xFFFFFFFF);

  // ── success ──
  static const Color success0 = Color(0xFF000000);
  static const Color success10 = Color(0xFF010F0A);
  static const Color success20 = Color(0xFF03271B);
  static const Color success30 = Color(0xFF074D35);
  static const Color success40 = Color(0xFF0B825A);
  static const Color success50 = Color(0xFF10B981); // seed
  static const Color success60 = Color(0xFF58CEA7);
  static const Color success70 = Color(0xFF9CE2CB);
  static const Color success80 = Color(0xFFCDF0E5);
  static const Color success90 = Color(0xFFECF9F5);
  static const Color success100 = Color(0xFFFFFFFF);

  // ── warning (Figma family name: "Yellow") ──
  static const Color warning0 = Color(0xFF000000);
  static const Color warning10 = Color(0xFF130D01);
  static const Color warning20 = Color(0xFF332102);
  static const Color warning30 = Color(0xFF664105);
  static const Color warning40 = Color(0xFFAC6F08);
  static const Color warning50 = Color(0xFFF59E0B); // seed
  static const Color warning60 = Color(0xFFF8BB54);
  static const Color warning70 = Color(0xFFFBD79A);
  static const Color warning80 = Color(0xFFFDEBCC);
  static const Color warning90 = Color(0xFFFEF7EC);
  static const Color warning100 = Color(0xFFFFFFFF);

  // ── error ──
  static const Color error0 = Color(0xFF000000);
  static const Color error10 = Color(0xFF140304);
  static const Color error20 = Color(0xFF35090B);
  static const Color error30 = Color(0xFF681216);
  static const Color error40 = Color(0xFFB01F26);
  static const Color error50 = Color(0xFFFB2C36); // seed
  static const Color error60 = Color(0xFFFC6B72);
  static const Color error70 = Color(0xFFFDA8AC);
  static const Color error80 = Color(0xFFFED3D5);
  static const Color error90 = Color(0xFFFFEEEF);
  static const Color error100 = Color(0xFFFFFFFF);
}

/// Brand palette: "Default" (violet) — Figma mode "Default".
class AppPaletteDefault {
  AppPaletteDefault._();

  // ── primary (brand) ──
  static const Color primary0 = Color(0xFF000000);
  static const Color primary10 = Color(0xFF090411);
  static const Color primary20 = Color(0xFF18092C);
  static const Color primary30 = Color(0xFF301357);
  static const Color primary40 = Color(0xFF512093);
  static const Color primary50 = Color(0xFF742DD2); // seed
  static const Color primary60 = Color(0xFF9E6CDF);
  static const Color primary70 = Color(0xFFC5A8EC);
  static const Color primary80 = Color(0xFFE2D3F6);
  static const Color primary90 = Color(0xFFF4EEFB);
  static const Color primary100 = Color(0xFFFFFFFF);

  // ── secondary ──
  static const Color secondary0 = Color(0xFF000000);
  static const Color secondary10 = Color(0xFF130E14);
  static const Color secondary20 = Color(0xFF322535);
  static const Color secondary30 = Color(0xFF63496A);
  static const Color secondary40 = Color(0xFFA77CB3);
  static const Color secondary50 = Color(0xFFEFB1FF); // seed
  static const Color secondary60 = Color(0xFFF4C8FF);
  static const Color secondary70 = Color(0xFFF8DFFF);
  static const Color secondary80 = Color(0xFFFCEFFF);
  static const Color secondary90 = Color(0xFFFEF9FF);
  static const Color secondary100 = Color(0xFFFFFFFF);
}

/// Brand palette: "Boby" (blue) — Figma mode "Boby".
class AppPaletteBoby {
  AppPaletteBoby._();

  // ── primary (brand) ──
  static const Color primary0 = Color(0xFF000000);
  static const Color primary10 = Color(0xFF090B14);
  static const Color primary20 = Color(0xFF171D35);
  static const Color primary30 = Color(0xFF2E3A68);
  static const Color primary40 = Color(0xFF4D62B0);
  static const Color primary50 = Color(0xFF6E8CFB); // seed
  static const Color primary60 = Color(0xFF99AEFC);
  static const Color primary70 = Color(0xFFC3CFFD);
  static const Color primary80 = Color(0xFFE1E7FE);
  static const Color primary90 = Color(0xFFF4F6FF);
  static const Color primary100 = Color(0xFFFFFFFF);

  // ── secondary ──
  // Figma exports this brand's Secondary scale as identical to the shared
  // Warning/"Yellow" scale, so it just points at AppPalette instead of
  // repeating the same literals under a second name.
  static const Color secondary0 = AppPalette.warning0;
  static const Color secondary10 = AppPalette.warning10;
  static const Color secondary20 = AppPalette.warning20;
  static const Color secondary30 = AppPalette.warning30;
  static const Color secondary40 = AppPalette.warning40;
  static const Color secondary50 = AppPalette.warning50; // seed
  static const Color secondary60 = AppPalette.warning60;
  static const Color secondary70 = AppPalette.warning70;
  static const Color secondary80 = AppPalette.warning80;
  static const Color secondary90 = AppPalette.warning90;
  static const Color secondary100 = AppPalette.warning100;
}

/// Brand palette: "Muny" (cyan-blue) — Figma mode "Muny".
class AppPaletteMuny {
  AppPaletteMuny._();

  // ── primary (brand) ──
  static const Color primary0 = Color(0xFF000000);
  static const Color primary10 = Color(0xFF010C13);
  static const Color primary20 = Color(0xFF031F33);
  static const Color primary30 = Color(0xFF053D65);
  static const Color primary40 = Color(0xFF0966AB);
  static const Color primary50 = Color(0xFF0D92F4); // seed
  static const Color primary60 = Color(0xFF55B3F7);
  static const Color primary70 = Color(0xFF9BD2FA);
  static const Color primary80 = Color(0xFFCCE8FD);
  static const Color primary90 = Color(0xFFECF6FE);
  static const Color primary100 = Color(0xFFFFFFFF);

  // ── secondary ──
  // Same as AppPaletteBoby: Figma gives this brand the shared Warning/
  // "Yellow" scale as its Secondary, so it points at AppPalette, not a copy.
  static const Color secondary0 = AppPalette.warning0;
  static const Color secondary10 = AppPalette.warning10;
  static const Color secondary20 = AppPalette.warning20;
  static const Color secondary30 = AppPalette.warning30;
  static const Color secondary40 = AppPalette.warning40;
  static const Color secondary50 = AppPalette.warning50; // seed
  static const Color secondary60 = AppPalette.warning60;
  static const Color secondary70 = AppPalette.warning70;
  static const Color secondary80 = AppPalette.warning80;
  static const Color secondary90 = AppPalette.warning90;
  static const Color secondary100 = AppPalette.warning100;
}
