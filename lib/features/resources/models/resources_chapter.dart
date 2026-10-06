import 'resources_file.dart';

class ResourcesChapter {
  const ResourcesChapter({
    required this.title,
    required this.files,
    this.ordinal,
    this.isCurrent = false,
  }) : assert(isCurrent || ordinal != null);

  final String title;
  final List<ResourcesFile> files;

  // Shown as "4th Chapter" unless this is the chapter being studied now, which
  // reads "Current Chapter" instead. Data, like the title, since how a number
  // is spelled out depends on the language.
  final String? ordinal;
  final bool isCurrent;
}
