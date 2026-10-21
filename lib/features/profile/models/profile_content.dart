import 'package:flutter/foundation.dart';
import 'package:foxora/features/profile/models/profile_menu_section.dart';
import 'package:foxora/features/profile/models/profile_user.dart';

/// Everything the Profile tab shows, loaded in one go.
@immutable
class ProfileContent {
  const ProfileContent({required this.user, required this.menuSections});

  final ProfileUser user;

  /// The menu cards, top to bottom.
  final List<ProfileMenuSection> menuSections;

  ProfileContent copyWith({
    ProfileUser? user,
    List<ProfileMenuSection>? menuSections,
  }) => ProfileContent(
    user: user ?? this.user,
    menuSections: menuSections ?? this.menuSections,
  );

  @override
  bool operator ==(Object other) =>
      other is ProfileContent &&
      other.user == user &&
      listEquals(other.menuSections, menuSections);

  @override
  int get hashCode => Object.hash(user, Object.hashAll(menuSections));
}
