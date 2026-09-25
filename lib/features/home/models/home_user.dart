class HomeUser {
  const HomeUser({
    required this.name,
    required this.avatarAsset,
    required this.streakDays,
  });

  final String name;
  final String avatarAsset;
  final int streakDays;
}
