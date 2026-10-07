import 'package:flutter/foundation.dart' show VoidCallback;

// One row of a menu card: an icon and a label, plus the switch some rows end
// with (Dark Mode). A row with a `route` opens that screen when tapped, one
// with an `onTap` runs it (opening a bottom sheet).
class ProfileMenuItem {
  const ProfileMenuItem({
    required this.iconAsset,
    required this.labelKey,
    this.hasToggle = false,
    this.route,
    this.onTap,
  });

  final String iconAsset;

  // A LabelKeys translation key, resolved where the row is drawn.
  final String labelKey;
  final bool hasToggle;

  // An AppRoutes name; null for a row that opens no screen.
  final String? route;

  // What a tap runs when the row opens no screen; null if it does nothing
  // (yet). A `route` wins when both are set.
  final VoidCallback? onTap;
}
