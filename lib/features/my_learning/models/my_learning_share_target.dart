import 'package:flutter/foundation.dart';

/// A network the certificate can be shared on.
@immutable
class MyLearningShareTarget {
  const MyLearningShareTarget({required this.name, required this.iconAsset});

  /// The network's own name ("Linkedin"), shown under "Share on".
  final String name;
  final String iconAsset;

  MyLearningShareTarget copyWith({String? name, String? iconAsset}) =>
      MyLearningShareTarget(
        name: name ?? this.name,
        iconAsset: iconAsset ?? this.iconAsset,
      );

  @override
  bool operator ==(Object other) =>
      other is MyLearningShareTarget &&
      other.name == name &&
      other.iconAsset == iconAsset;

  @override
  int get hashCode => Object.hash(name, iconAsset);
}
