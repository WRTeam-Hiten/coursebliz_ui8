class MyCourseMessagePart {
  const MyCourseMessagePart(this.text, {this.isMention = false});

  final String text;

  // A mention (e.g. "@All") is drawn underlined.
  final bool isMention;
}
