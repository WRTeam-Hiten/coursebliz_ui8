// ────────────────────────────────────────────────────────────────
// ProfileRepository
// Dummy Profile data, taken from the Figma design. Swapping in a real API
// only changes this file — the methods keep returning the same models.
// ────────────────────────────────────────────────────────────────
import '../../../core/constants/assets_constants.dart';
import '../../../core/constants/label_keys.dart';
import '../../../core/routes/app_routes.dart';
import '../../billing_details/widgets/billing_details_sheet.dart';
import '../../logout/widgets/logout_sheet.dart';
import '../../system_language/widgets/system_language_sheet.dart';
import '../models/profile_menu_item.dart';
import '../models/profile_menu_section.dart';
import '../models/profile_user.dart';

class ProfileRepository {
  const ProfileRepository();

  ProfileUser getUser() => const ProfileUser(
    name: 'Noah Thompson',
    email: 'steavermn234@gmail.com',
    photoAsset: AssetsConstants.profilePhoto,
    completedCourses: 4,
    totalCourses: 6,
    certificates: 2,
    streakDays: 12,
    rewards: 12,
  );

  List<ProfileMenuSection> getMenuSections() => const [
    ProfileMenuSection(
      items: [
        ProfileMenuItem(
          iconAsset: AssetsConstants.homeHeart,
          labelKey: LabelKeys.profileFavorites,
          route: AppRoutes.favoriteCourses,
        ),
        ProfileMenuItem(
          iconAsset: AssetsConstants.profileBilling,
          labelKey: LabelKeys.profileBillingDetails,
          onTap: BillingDetailsSheet.show,
        ),
        ProfileMenuItem(
          iconAsset: AssetsConstants.profileNotifications,
          labelKey: LabelKeys.profileNotifications,
          route: AppRoutes.notifications,
        ),
        ProfileMenuItem(
          iconAsset: AssetsConstants.myCourseResources,
          labelKey: LabelKeys.profilePurchaseHistory,
          route: AppRoutes.purchaseHistory,
        ),
        ProfileMenuItem(
          iconAsset: AssetsConstants.profileLanguage,
          labelKey: LabelKeys.profileSystemLanguage,
          onTap: SystemLanguageSheet.show,
        ),
        ProfileMenuItem(
          iconAsset: AssetsConstants.profileDarkMode,
          labelKey: LabelKeys.profileDarkMode,
          hasToggle: true,
        ),
      ],
    ),
    // Figma's third row here is a second "Billing Details" (with the file
    // icon, not the receipt of the first card), kept as drawn; it opens the
    // same sheet.
    ProfileMenuSection(
      items: [
        ProfileMenuItem(
          iconAsset: AssetsConstants.profileShield,
          labelKey: LabelKeys.profileHelpCenter,
        ),
        ProfileMenuItem(
          iconAsset: AssetsConstants.profileShield,
          labelKey: LabelKeys.profilePrivacyPolicy,
        ),
        ProfileMenuItem(
          iconAsset: AssetsConstants.myCourseResources,
          labelKey: LabelKeys.profileBillingDetails,
          onTap: BillingDetailsSheet.show,
        ),
      ],
    ),
    ProfileMenuSection(
      items: [
        ProfileMenuItem(
          iconAsset: AssetsConstants.profileLogout,
          labelKey: LabelKeys.profileLogout,
          onTap: LogoutSheet.show,
        ),
        ProfileMenuItem(
          iconAsset: AssetsConstants.profileDelete,
          labelKey: LabelKeys.profileDeleteAccount,
        ),
      ],
    ),
  ];
}
