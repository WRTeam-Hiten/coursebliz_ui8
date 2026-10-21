import 'package:flutter/foundation.dart';
import 'package:foxora/features/profile/models/profile_menu_item.dart';

/// A white card of menu rows, separated by hairlines.
@immutable
class ProfileMenuSection {
  const ProfileMenuSection({required this.items});

  final List<ProfileMenuItem> items;

  ProfileMenuSection copyWith({List<ProfileMenuItem>? items}) =>
      ProfileMenuSection(items: items ?? this.items);

  @override
  bool operator ==(Object other) =>
      other is ProfileMenuSection && listEquals(other.items, items);

  @override
  int get hashCode => Object.hashAll(items);
}
