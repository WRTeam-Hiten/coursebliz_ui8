// ────────────────────────────────────────────────────────────────
// ProfileRepository
// Demo Profile data, taken from the Figma design: the learner and the menu
// cards. Swapping in a real API only changes the method bodies.
// ────────────────────────────────────────────────────────────────
import 'package:foxora/core/constants/app_assets.dart';
import 'package:foxora/core/constants/app_strings.dart';
import 'package:foxora/core/data/app_delays.dart';
import 'package:foxora/core/routes/app_routes.dart';
import 'package:foxora/features/profile/models/profile_content.dart';
import 'package:foxora/features/profile/models/profile_menu_action.dart';
import 'package:foxora/features/profile/models/profile_menu_item.dart';
import 'package:foxora/features/profile/models/profile_menu_section.dart';
import 'package:foxora/features/profile/models/profile_user.dart';

class ProfileRepository {
  const ProfileRepository();

  /// The signed-in learner and the menu cards, top to bottom. Throws when the
  /// data cannot be loaded.
  Future<ProfileContent> fetchContent() async {
    await Future<void>.delayed(AppDelays.network);
    return const ProfileContent(user: _user, menuSections: _menuSections);
  }

  // The same learner the rest of the app shows: six courses in My Learning
  // (three finished), the 79 day streak and its three rewards.
  static const ProfileUser _user = ProfileUser(
    name: 'Noah Thompson',
    email: 'noah.thompson@example.com',
    photoAsset: AppAssets.profilePhoto,
    completedCourses: 3,
    totalCourses: 6,
    certificates: 2,
    streakDays: 79,
    rewards: 3,
  );

  static const List<ProfileMenuSection> _menuSections = [
    ProfileMenuSection(
      items: [
        ProfileMenuItem(
          iconAsset: AppAssets.homeHeart,
          labelKey: AppStrings.profileFavorites,
          route: AppRoutes.favoriteCourses,
        ),
        ProfileMenuItem(
          iconAsset: AppAssets.profileBilling,
          labelKey: AppStrings.profileBillingDetails,
          action: ProfileMenuAction.billingDetails,
        ),
        ProfileMenuItem(
          iconAsset: AppAssets.profileNotifications,
          labelKey: AppStrings.profileNotifications,
          route: AppRoutes.notifications,
        ),
        ProfileMenuItem(
          iconAsset: AppAssets.myCourseResources,
          labelKey: AppStrings.profilePurchaseHistory,
          route: AppRoutes.purchaseHistory,
        ),
        ProfileMenuItem(
          iconAsset: AppAssets.profileLanguage,
          labelKey: AppStrings.profileSystemLanguage,
          action: ProfileMenuAction.systemLanguage,
        ),
        ProfileMenuItem(
          iconAsset: AppAssets.profileDarkMode,
          labelKey: AppStrings.profileDarkMode,
          hasToggle: true,
        ),
      ],
    ),
    // Help Center and Privacy Policy have no screen in this template, so they
    // show the demo notice (the kit has no help icon; both keep the shield).
    ProfileMenuSection(
      items: [
        ProfileMenuItem(
          iconAsset: AppAssets.profileShield,
          labelKey: AppStrings.profileHelpCenter,
          action: ProfileMenuAction.demoNotice,
        ),
        ProfileMenuItem(
          iconAsset: AppAssets.profileShield,
          labelKey: AppStrings.profilePrivacyPolicy,
          action: ProfileMenuAction.demoNotice,
        ),
      ],
    ),
    ProfileMenuSection(
      items: [
        ProfileMenuItem(
          iconAsset: AppAssets.profileLogout,
          labelKey: AppStrings.profileLogout,
          action: ProfileMenuAction.logout,
        ),
        ProfileMenuItem(
          iconAsset: AppAssets.profileDelete,
          labelKey: AppStrings.profileDeleteAccount,
          action: ProfileMenuAction.demoNotice,
        ),
      ],
    ),
  ];
}
