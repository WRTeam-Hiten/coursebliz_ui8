import 'package:flutter/foundation.dart';

// A piece of a chat bubble's text.
@immutable
class MyCourseMessagePart {
  const MyCourseMessagePart(this.text, {this.isMention = false});

  final String text;

  // A mention (e.g. "@All") is drawn underlined.
  final bool isMention;

  MyCourseMessagePart copyWith({String? text, bool? isMention}) =>
      MyCourseMessagePart(
        text ?? this.text,
        isMention: isMention ?? this.isMention,
      );

  @override
  bool operator ==(Object other) =>
      other is MyCourseMessagePart &&
      other.text == text &&
      other.isMention == isMention;

  @override
  int get hashCode => Object.hash(text, isMention);
}
