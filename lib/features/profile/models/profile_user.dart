// What the Profile screen shows of the signed-in user: who they are, how far
// along they are and their streak / rewards.
class ProfileUser {
  const ProfileUser({
    required this.name,
    required this.email,
    required this.photoAsset,
    required this.completedCourses,
    required this.totalCourses,
    required this.certificates,
    required this.streakDays,
    required this.rewards,
  });

  final String name;
  final String email;
  final String photoAsset;
  final int completedCourses;
  final int totalCourses;
  final int certificates;
  final int streakDays;
  final int rewards;
}
