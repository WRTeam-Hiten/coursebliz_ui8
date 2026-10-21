import 'package:flutter/foundation.dart';
import 'package:foxora/features/profile/models/profile_menu_action.dart';

// One row of a menu card: an icon and a label, plus the switch some rows end
// with (Dark Mode). A row with a `route` opens that screen when tapped, one
// with an `action` runs it (opening a bottom sheet).
@immutable
class ProfileMenuItem {
  const ProfileMenuItem({
    required this.iconAsset,
    required this.labelKey,
    this.hasToggle = false,
    this.route,
    this.action,
  });

  final String iconAsset;

  // A AppStrings translation key, resolved where the row is drawn.
  final String labelKey;
  final bool hasToggle;

  // An AppRoutes name; null for a row that opens no screen.
  final String? route;

  // What a tap runs when the row opens no screen; null if it does nothing. A
  // `route` wins when both are set.
  final ProfileMenuAction? action;

  ProfileMenuItem copyWith({
    String? iconAsset,
    String? labelKey,
    bool? hasToggle,
    String? route,
    ProfileMenuAction? action,
  }) => ProfileMenuItem(
    iconAsset: iconAsset ?? this.iconAsset,
    labelKey: labelKey ?? this.labelKey,
    hasToggle: hasToggle ?? this.hasToggle,
    route: route ?? this.route,
    action: action ?? this.action,
  );

  @override
  bool operator ==(Object other) =>
      other is ProfileMenuItem &&
      other.iconAsset == iconAsset &&
      other.labelKey == labelKey &&
      other.hasToggle == hasToggle &&
      other.route == route &&
      other.action == action;

  @override
  int get hashCode =>
      Object.hash(iconAsset, labelKey, hasToggle, route, action);
}
