import 'package:flutter/foundation.dart';

// One file a chapter shares: its name and how big it is.
@immutable
class ResourcesFile {
  const ResourcesFile({required this.name, required this.sizeBytes});

  // Content from the backend, not a translation key.
  final String name;

  // The file's size in bytes; the tile shows it in kb or MB.
  final int sizeBytes;

  ResourcesFile copyWith({String? name, int? sizeBytes}) => ResourcesFile(
    name: name ?? this.name,
    sizeBytes: sizeBytes ?? this.sizeBytes,
  );

  @override
  bool operator ==(Object other) =>
      other is ResourcesFile &&
      other.name == name &&
      other.sizeBytes == sizeBytes;

  @override
  int get hashCode => Object.hash(name, sizeBytes);
}
