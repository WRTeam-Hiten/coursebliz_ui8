import 'package:flutter/foundation.dart';

// What an open assignment shows under its row: the resource file and the
// instructions, above the upload button.
@immutable
class AssignmentsQuizzesSubmission {
  const AssignmentsQuizzesSubmission({
    required this.fileName,
    required this.fileSizeBytes,
    required this.description,
  });

  // Content from the backend, not translation keys.
  final String fileName;
  final String description;

  // The resource file's size in bytes; the tile shows it in kb or MB.
  final int fileSizeBytes;

  AssignmentsQuizzesSubmission copyWith({
    String? fileName,
    int? fileSizeBytes,
    String? description,
  }) => AssignmentsQuizzesSubmission(
    fileName: fileName ?? this.fileName,
    fileSizeBytes: fileSizeBytes ?? this.fileSizeBytes,
    description: description ?? this.description,
  );

  @override
  bool operator ==(Object other) =>
      other is AssignmentsQuizzesSubmission &&
      other.fileName == fileName &&
      other.fileSizeBytes == fileSizeBytes &&
      other.description == description;

  @override
  int get hashCode => Object.hash(fileName, fileSizeBytes, description);
}
