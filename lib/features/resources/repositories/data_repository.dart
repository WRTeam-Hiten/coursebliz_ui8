// ────────────────────────────────────────────────────────────────
// ResourcesRepository
// Demo Resources, laid out like the Figma design. Swapping in a real API only
// changes this file; the method keeps returning the same models.
// ────────────────────────────────────────────────────────────────
import 'package:foxora/core/data/app_delays.dart';
import 'package:foxora/features/resources/models/resources_chapter.dart';
import 'package:foxora/features/resources/models/resources_file.dart';

class ResourcesRepository {
  const ResourcesRepository();

  static const int _kb = 1024;
  static const int _mb = _kb * _kb;

  /// The course's chapters that share files, the current one first, after
  /// the network delay. An empty list means no chapter shares a file yet.
  /// Throws when the server cannot be reached.
  Future<List<ResourcesChapter>> fetchChapters() async {
    await Future<void>.delayed(AppDelays.network);
    return const [
      ResourcesChapter(
        title: 'Making Interactive Elements',
        number: 4,
        isCurrent: true,
        files: [
          ResourcesFile(name: 'Glacier Graphs.pdf', sizeBytes: _mb * 3 ~/ 2),
          ResourcesFile(name: 'unicorn-stair.js', sizeBytes: 18 * _kb),
        ],
      ),
      ResourcesChapter(
        title: 'Prototyping Basics',
        number: 3,
        files: [
          ResourcesFile(
            name: 'Prototype Flow Kit.fig',
            sizeBytes: _mb * 62 ~/ 10,
          ),
        ],
      ),
      ResourcesChapter(
        title: 'Getting Started with Motion',
        number: 1,
        files: [
          ResourcesFile(
            name: 'Easing Curves Cheatsheet.pdf',
            sizeBytes: 840 * _kb,
          ),
          ResourcesFile(name: 'hover-states.css', sizeBytes: 6 * _kb),
          ResourcesFile(name: 'button-press.json', sizeBytes: 92 * _kb),
        ],
      ),
    ];
  }
}
