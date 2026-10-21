import 'package:flutter/foundation.dart';
import 'package:foxora/core/data/models/course_filter.dart';
import 'package:foxora/core/data/models/course_filter_options.dart';
import 'package:foxora/features/explore_filter/models/explore_filter_category.dart';
import 'package:foxora/features/explore_filter/models/explore_filter_tab.dart';

/// What the filter sheet offers: the category cards and the languages a
/// course can be picked by, beside the fixed Price, Learning level and
/// Duration bands. It also turns the sheet's picks (positions in each tab)
/// into the CourseFilter that Apply hands back, and back again.
@immutable
class ExploreFilterOptions {
  const ExploreFilterOptions({
    required this.categories,
    required this.languages,
  });

  /// The Categories tab's cards, in display order.
  final List<ExploreFilterCategory> categories;

  /// The languages courses are taught in, as the backend names them.
  final List<String> languages;

  /// The translated rows of an option tab (every tab but Categories).
  List<String> optionLabels(ExploreFilterTab tab) => switch (tab) {
    ExploreFilterTab.categories => const [],
    ExploreFilterTab.price => [for (final r in PriceRange.values) r.label],
    ExploreFilterTab.learningLevel => [
      for (final l in CourseLevel.values) l.label,
    ],
    ExploreFilterTab.languages => languages,
    ExploreFilterTab.duration => [
      for (final d in DurationRange.values) d.label,
    ],
  };

  /// The filter the sheet's [picks] (positions in each tab) stand for.
  CourseFilter toFilter(Map<ExploreFilterTab, Set<int>> picks) {
    T? single<T>(ExploreFilterTab tab, List<T> values) {
      final picked = picks[tab];
      return picked == null || picked.isEmpty ? null : values[picked.first];
    }

    return CourseFilter(
      categoryIds: {
        for (final i in picks[ExploreFilterTab.categories] ?? const <int>{})
          categories[i].id,
      },
      price: single(ExploreFilterTab.price, PriceRange.values),
      level: single(ExploreFilterTab.learningLevel, CourseLevel.values),
      languages: {
        for (final i in picks[ExploreFilterTab.languages] ?? const <int>{})
          languages[i],
      },
      duration: single(ExploreFilterTab.duration, DurationRange.values),
    );
  }

  /// The positions in each tab that [filter] picks, for opening the sheet on
  /// the filter in use.
  Map<ExploreFilterTab, Set<int>> picksFor(CourseFilter filter) {
    final price = filter.price;
    final level = filter.level;
    final duration = filter.duration;

    return {
      ExploreFilterTab.categories: {
        for (final (i, category) in categories.indexed)
          if (filter.categoryIds.contains(category.id)) i,
      },
      ExploreFilterTab.price: {?price?.index},
      ExploreFilterTab.learningLevel: {?level?.index},
      ExploreFilterTab.languages: {
        for (final (i, language) in languages.indexed)
          if (filter.languages.contains(language)) i,
      },
      ExploreFilterTab.duration: {?duration?.index},
    };
  }

  ExploreFilterOptions copyWith({
    List<ExploreFilterCategory>? categories,
    List<String>? languages,
  }) => ExploreFilterOptions(
    categories: categories ?? this.categories,
    languages: languages ?? this.languages,
  );

  @override
  bool operator ==(Object other) =>
      other is ExploreFilterOptions &&
      listEquals(other.categories, categories) &&
      listEquals(other.languages, languages);

  @override
  int get hashCode =>
      Object.hash(Object.hashAll(categories), Object.hashAll(languages));
}
