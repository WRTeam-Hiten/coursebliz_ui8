class MyCoursePlayer {
  const MyCoursePlayer({
    required this.previewAsset,
    required this.position,
    required this.duration,
    required this.progress,
  });

  final String previewAsset;

  // Elapsed and total time, as the timeline shows them.
  final String position;
  final String duration;

  // Played share of the timeline, 0 to 1.
  final double progress;
}
