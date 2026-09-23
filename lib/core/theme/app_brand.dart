/// The set of brand palettes exported from Figma (one per "mode": Default,
/// Boby, Muny). Each brand only changes the Primary + Secondary tonal
/// scales in [AppColors]-family Layer 0 classes — Neutral/Success/Warning/
/// Error stay the same across brands.
///
/// [ColorTokens] and [AppTheme] take an [AppBrand] so the app can build a
/// light + dark [ColorScheme] for whichever brand is currently active.
enum AppBrand { defaultBrand, boby, muny }
