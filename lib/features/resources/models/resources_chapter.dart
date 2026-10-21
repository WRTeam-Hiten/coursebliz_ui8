import 'package:flutter/foundation.dart';
import 'package:foxora/features/resources/models/resources_file.dart';

// One chapter's card: its title, its number in the course and its files.
@immutable
class ResourcesChapter {
  const ResourcesChapter({
    required this.title,
    required this.number,
    required this.files,
    this.isCurrent = false,
  });

  // Content from the backend, not a translation key.
  final String title;

  // The chapter's place in the course, shown as "3rd Chapter" unless this is
  // the chapter being studied now, which reads "Current Chapter" instead.
  final int number;
  final List<ResourcesFile> files;
  final bool isCurrent;

  ResourcesChapter copyWith({
    String? title,
    int? number,
    List<ResourcesFile>? files,
    bool? isCurrent,
  }) => ResourcesChapter(
    title: title ?? this.title,
    number: number ?? this.number,
    files: files ?? this.files,
    isCurrent: isCurrent ?? this.isCurrent,
  );

  @override
  bool operator ==(Object other) =>
      other is ResourcesChapter &&
      other.title == title &&
      other.number == number &&
      listEquals(other.files, files) &&
      other.isCurrent == isCurrent;

  @override
  int get hashCode =>
      Object.hash(title, number, Object.hashAll(files), isCurrent);
}
