// ────────────────────────────────────────────────────────────────
// FavoritesController
// Which courses the user has hearted, kept for the whole app so a course
// favorited on one screen shows as favorited on every other (see
// HomeCourse.favoriteKey). Held in memory for now; a real API would load and
// save it here.
// ────────────────────────────────────────────────────────────────
import 'package:get/get.dart';

class FavoritesController extends GetxController {
  static FavoritesController get to => Get.find<FavoritesController>();

  final RxSet<String> _favorites = <String>{}.obs;

  // The favorites in the order they were hearted. Read inside an Obx, so the
  // Favorites screen follows every heart in the app.
  List<String> get keys => _favorites.toList();

  bool isFavorite(String key) => _favorites.contains(key);

  void toggle(String key) {
    if (!_favorites.remove(key)) _favorites.add(key);
  }
}
