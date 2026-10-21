import 'package:flutter/foundation.dart';

// The video player's state: the preview frame and how far it has played.
@immutable
class MyCoursePlayer {
  const MyCoursePlayer({
    required this.previewAsset,
    required this.position,
    required this.duration,
  });

  final String previewAsset;

  // Elapsed and total time.
  final Duration position;
  final Duration duration;

  // Played share of the timeline, 0 to 1.
  double get progress => duration == Duration.zero
      ? 0
      : (position.inMilliseconds / duration.inMilliseconds).clamp(0.0, 1.0);

  MyCoursePlayer copyWith({
    String? previewAsset,
    Duration? position,
    Duration? duration,
  }) => MyCoursePlayer(
    previewAsset: previewAsset ?? this.previewAsset,
    position: position ?? this.position,
    duration: duration ?? this.duration,
  );

  @override
  bool operator ==(Object other) =>
      other is MyCoursePlayer &&
      other.previewAsset == previewAsset &&
      other.position == position &&
      other.duration == duration;

  @override
  int get hashCode => Object.hash(previewAsset, position, duration);
}
