// One row of a menu card: an icon and a label, plus the switch some rows end
// with (Dark Mode). A row with a `route` opens that screen when tapped.
class ProfileMenuItem {
  const ProfileMenuItem({
    required this.iconAsset,
    required this.labelKey,
    this.hasToggle = false,
    this.route,
  });

  final String iconAsset;

  // A LabelKeys translation key, resolved where the row is drawn.
  final String labelKey;
  final bool hasToggle;

  // An AppRoutes name; null for a row that opens nothing (yet).
  final String? route;
}
