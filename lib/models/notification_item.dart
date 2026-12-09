import 'package:hernandez_mobprog/models/post.dart';

class NotificationItem {
  final String userName;
  final String postTitle;
  final String description;
  final DateTime date;
  final String avatarPath;
  final bool isRead;

  /// Picture of the post the notification is about (asset or network).
  final String imagePath;
  final int numOfLikes;

  const NotificationItem({
    required this.userName,
    required this.postTitle,
    required this.description,
    required this.date,
    this.avatarPath = '',
    this.isRead = false,
    this.imagePath = '',
    this.numOfLikes = 0,
  });

  /// The post this notification points to, so it can open in DetailScreen.
  Post toPost() => Post(
        userName: userName,
        avatarPath: avatarPath,
        content: description,
        date: date,
        numOfLikes: numOfLikes,
        imagePath: imagePath,
      );
}
