// One row of a menu card: an icon and a label, plus the switch some rows end
// with (Dark Mode).
class ProfileMenuItem {
  const ProfileMenuItem({
    required this.iconAsset,
    required this.labelKey,
    this.hasToggle = false,
  });

  final String iconAsset;

  // A LabelKeys translation key, resolved where the row is drawn.
  final String labelKey;
  final bool hasToggle;
}
