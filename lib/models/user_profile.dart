class UserProfile {
  /// Short name shown in the AppBar.
  final String name;

  /// Full name shown under the profile picture.
  final String fullName;
  final int followers;
  final int following;
  final String avatarPath;
  final String coverPath;

  const UserProfile({
    required this.name,
    required this.fullName,
    required this.followers,
    required this.following,
    this.avatarPath = '',
    this.coverPath = '',
  });
}
