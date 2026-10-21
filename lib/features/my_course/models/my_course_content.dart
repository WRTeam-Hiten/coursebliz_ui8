import 'package:flutter/foundation.dart';
import 'package:foxora/features/my_course/models/my_course_chapter.dart';
import 'package:foxora/features/my_course/models/my_course_info.dart';
import 'package:foxora/features/my_course/models/my_course_message_day.dart';
import 'package:foxora/features/my_course/models/my_course_now_playing.dart';
import 'package:foxora/features/my_course/models/my_course_player.dart';

// Everything the My Course screen shows for one bought course.
@immutable
class MyCourseContent {
  const MyCourseContent({
    required this.player,
    required this.nowPlaying,
    required this.chapters,
    required this.messageDays,
    required this.info,
  });

  final MyCoursePlayer player;
  final MyCourseNowPlaying nowPlaying;

  // The My Progress tab's chapters.
  final List<MyCourseChapter> chapters;

  // The Discussion tab's chat, oldest day first.
  final List<MyCourseMessageDay> messageDays;

  // The Course Info tab's course.
  final MyCourseInfo info;

  MyCourseContent copyWith({
    MyCoursePlayer? player,
    MyCourseNowPlaying? nowPlaying,
    List<MyCourseChapter>? chapters,
    List<MyCourseMessageDay>? messageDays,
    MyCourseInfo? info,
  }) => MyCourseContent(
    player: player ?? this.player,
    nowPlaying: nowPlaying ?? this.nowPlaying,
    chapters: chapters ?? this.chapters,
    messageDays: messageDays ?? this.messageDays,
    info: info ?? this.info,
  );

  @override
  bool operator ==(Object other) =>
      other is MyCourseContent &&
      other.player == player &&
      other.nowPlaying == nowPlaying &&
      listEquals(other.chapters, chapters) &&
      listEquals(other.messageDays, messageDays) &&
      other.info == info;

  @override
  int get hashCode => Object.hash(
    player,
    nowPlaying,
    Object.hashAll(chapters),
    Object.hashAll(messageDays),
    info,
  );
}
