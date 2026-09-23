import 'package:get/get.dart';

import '../../features/home/screens/home_screen.dart';
import 'app_routes.dart';

class AppPages {
  AppPages._();

  static final List<GetPage> pages = [
    GetPage(name: AppRoutes.home, page: () => const HomeScreen()),
  ];
}
