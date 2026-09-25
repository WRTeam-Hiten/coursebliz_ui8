import 'package:get/get.dart';

import '../../features/create_account/screens/create_account_screen.dart';
import '../../features/home/screens/home_screen.dart';
import '../../features/login/screens/login_screen.dart';
import '../../features/login/screens/reset_link_sent_screen.dart';
import '../../features/onboarding/screens/onboarding_screen.dart';
import '../../features/splash/screens/splash_screen.dart';
import '../constants/theme_constants.dart';
import 'app_routes.dart';

class AppPages {
  AppPages._();

  static final List<GetPage> pages = [
    GetPage(name: AppRoutes.splash, page: () => const SplashScreen()),
    GetPage(name: AppRoutes.onboarding, page: () => const OnboardingScreen()),
    GetPage(name: AppRoutes.login, page: () => const LoginScreen()),
    GetPage(
      name: AppRoutes.createAccount,
      page: () => const CreateAccountScreen(),
    ),
    GetPage(
      name: AppRoutes.resetLinkSent,
      page: () => const ResetLinkSentScreen(),
    ),
    GetPage(
      name: AppRoutes.home,
      page: () => const HomeScreen(),
      transition: Transition.fadeIn,
      transitionDuration: ThemeConstants.pageTransitionDuration,
    ),
  ];
}
