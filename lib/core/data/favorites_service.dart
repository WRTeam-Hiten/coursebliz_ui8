// ────────────────────────────────────────────────────────────────
// FavoritesService
// Which courses the user has hearted, shared by the whole app so a course
// favorited on one screen shows as favorited on every other (see
// Course.favoriteKey). Held in memory; a real API would load and save it here.
//
// [keys] gets a new list on every change, so a ValueListenableBuilder around
// a heart or the Favorites list rebuilds when it changes.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/foundation.dart';

class FavoritesService {
  FavoritesService._();

  /// The one instance the app shares.
  static final FavoritesService instance = FavoritesService._();

  /// The favorite keys, in the order they were hearted.
  final ValueNotifier<List<String>> keys = ValueNotifier(const []);

  /// Whether the course with [key] is a favorite.
  bool isFavorite(String key) => keys.value.contains(key);

  /// Hearts the course with [key], or un-hearts it when it already is one.
  void toggle(String key) {
    final current = keys.value;
    keys.value = current.contains(key)
        ? [
            for (final k in current)
              if (k != key) k,
          ]
        : [...current, key];
  }
}
