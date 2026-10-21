/// Where a chapter stands, which picks its status dot and round button.
enum AppChapterStatus {
  /// Finished: active dot, check button.
  completed,

  /// Open to play: active dot, play button.
  inProgress,

  /// Not open yet: idle dot, lock button.
  locked,
}
