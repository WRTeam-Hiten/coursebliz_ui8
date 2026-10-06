// ────────────────────────────────────────────────────────────────
// ResourcesRepository
// Dummy Resources data, taken from the Figma design (its spelling included).
// Swapping in a real API only changes this file — the methods keep returning
// the same models.
// ────────────────────────────────────────────────────────────────
import '../models/resources_chapter.dart';
import '../models/resources_file.dart';

class ResourcesRepository {
  const ResourcesRepository();

  List<ResourcesChapter> getChapters() => const [
    ResourcesChapter(
      title: 'Making Interactive Elements',
      isCurrent: true,
      files: [
        ResourcesFile(name: 'Glacier Graphs.pdf', size: '1.5 kb'),
        ResourcesFile(name: 'Univorn-strair.js', size: '1.5 kb'),
      ],
    ),
    ResourcesChapter(
      title: 'Making Interactive Elements',
      ordinal: '4th',
      files: [ResourcesFile(name: 'Glacier Graphs.pdf', size: '1.5 kb')],
    ),
    ResourcesChapter(
      title: 'Making Interactive Elements',
      ordinal: '5th',
      files: [
        ResourcesFile(name: 'Glacier Graphs.pdf', size: '1.5 kb'),
        ResourcesFile(name: 'Univorn-strair.js', size: '1.5 kb'),
        ResourcesFile(name: 'Univorn-strair.js', size: '1.5 kb'),
      ],
    ),
  ];
}
