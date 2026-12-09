import 'package:material_ui/material_ui.dart';
import 'package:hernandez_mobprog/models/about_entry.dart';
import 'package:hernandez_mobprog/models/notification_item.dart';
import 'package:hernandez_mobprog/models/post.dart';
import 'package:hernandez_mobprog/models/user_profile.dart';

DateTime _ago({int minutes = 0, int hours = 0, int days = 0}) =>
    DateTime.now().subtract(Duration(minutes: minutes, hours: hours, days: days));

/// Network avatar for a name (stable picture per seed).
String _net(String seed, [int w = 200, int h = 200]) =>
    'https://picsum.photos/seed/$seed/$w/$h';

const String _myAvatar = 'assets/images/profile.jpg';
const String _ironMan = 'assets/images/iron_man.jpg';

/// Enhancement 1 + 2: owner of the Profile tab.
const UserProfile profile = UserProfile(
  name: 'Moncito Hernandez',
  fullName: 'Moncito Glenn Hernandez',
  followers: 2350,
  following: 487,
  avatarPath: _myAvatar,
  coverPath: 'https://picsum.photos/seed/monciverse-cover/800/450',
);

/// 10 posts. Avatars and images mix asset paths, network URLs and empty
/// values (empty or broken values use the fallback).
final List<Post> posts = [
  Post(
    userName: 'Steve Rogers',
    avatarPath: _net('steve'),
    content: 'I can do this all day! #AvengersAssemble',
    date: _ago(minutes: 12),
    numOfLikes: 10,
    numOfComments: 4,
    numOfShares: 1,
  ),
  Post(
    userName: 'Tony Stark',
    avatarPath: _ironMan,
    content: 'I am Iron Man. #GeniusBillionairePlayboyPhilanthropist',
    date: _ago(hours: 2),
    numOfLikes: 3000,
    numOfComments: 845,
    numOfShares: 320,
    imagePath: _ironMan, // asset image
  ),
  Post(
    userName: 'Cyrus Robles',
    avatarPath: '', // empty -> initials fallback
    content: 'Kamusta! Weekend trip photos coming soon.',
    date: _ago(hours: 5),
    numOfLikes: 58,
    numOfComments: 12,
    numOfShares: 2,
    imagePath: _net('mountain-trip', 800, 500), // network image
  ),
  Post(
    userName: 'Robin Juanatas',
    avatarPath: _net('robin'),
    content: 'Kicking off the holiday season with Cyril Wick!',
    date: _ago(days: 1),
    numOfLikes: 245,
    numOfComments: 37,
    numOfShares: 9,
    hasPlaceholder: true,
  ),
  Post(
    userName: 'Natasha Romanoff',
    avatarPath: 'https://invalid.example/broken.jpg', // broken -> fallback
    content: 'Training day. No days off. #RedRoom',
    date: _ago(days: 2),
    numOfLikes: 1820,
    numOfComments: 203,
    numOfShares: 44,
    imagePath: '', // empty image -> no image
    hasPlaceholder: true,
  ),
  Post(
    userName: 'Bruce Banner',
    avatarPath: _net('bruce'),
    content: "That's my secret, Cap. I'm always angry.",
    date: _ago(days: 3),
    numOfLikes: 970,
    numOfComments: 88,
    numOfShares: 15,
  ),
  Post(
    userName: 'Peter Parker',
    avatarPath: _net('peter'),
    content: "Mr. Stark, I don't feel so good... just kidding, exam week.",
    date: _ago(days: 4),
    numOfLikes: 12500,
    numOfComments: 1300,
    numOfShares: 640,
    imagePath: _net('city-night', 800, 500),
  ),
  Post(
    userName: 'Wanda Maximoff',
    avatarPath: '',
    content: 'Home is where the sitcom is.',
    date: _ago(days: 6),
    numOfLikes: 430,
    numOfComments: 51,
    numOfShares: 7,
    imagePath: 'https://invalid.example/missing.jpg', // broken -> placeholder
  ),
  Post(
    userName: 'Thor Odinson',
    avatarPath: _net('thor'),
    content: 'Another! *throws mug* #Asgard',
    date: _ago(days: 10),
    numOfLikes: 2200,
    numOfComments: 190,
    numOfShares: 60,
  ),
  Post(
    userName: profile.fullName,
    avatarPath: profile.avatarPath,
    content: 'Lab Activity 3A: profile screen with tabs, About and a photo grid. #INF248',
    date: _ago(hours: 1),
    numOfLikes: 77,
    numOfComments: 9,
    numOfShares: 3,
    imagePath: _net('lab3a-desk', 800, 500),
  ),
];

/// 20 notifications with asset, network and empty avatars.
final List<NotificationItem> notifications = [
  NotificationItem(userName: 'Tony Stark', imagePath: _ironMan, numOfLikes: 3000, avatarPath: _ironMan, postTitle: 'Reacted to your post', description: 'Lab Activity 3A: profile screen...', date: _ago(minutes: 3)),
  NotificationItem(userName: 'Steve Rogers', imagePath: _net('shield-post', 800, 600), numOfLikes: 25, avatarPath: _net('steve'), postTitle: 'Commented on your post', description: '"Nice work, soldier."', date: _ago(minutes: 18)),
  NotificationItem(userName: 'Cyrus Robles', postTitle: 'Sent you a friend request', description: '12 mutual friends', date: _ago(minutes: 45)),
  NotificationItem(userName: 'Robin Juanatas', imagePath: _net('holiday-party', 800, 600), numOfLikes: 48, avatarPath: _net('robin'), postTitle: 'Tagged you in a post', description: 'Kicking off the holiday season...', date: _ago(hours: 1)),
  NotificationItem(userName: 'Natasha Romanoff', numOfLikes: 7, avatarPath: 'https://invalid.example/broken.jpg', postTitle: 'Shared your post', description: 'Training day. No days off.', date: _ago(hours: 2)),
  NotificationItem(userName: 'Bruce Banner', avatarPath: _net('bruce'), postTitle: 'Mentioned you in a comment', description: '"@Moncito check this out"', date: _ago(hours: 3)),
  NotificationItem(userName: 'Peter Parker', imagePath: _net('city-night', 800, 600), numOfLikes: 152, avatarPath: _net('peter'), postTitle: 'Posted a new photo', description: 'City at night', date: _ago(hours: 5)),
  NotificationItem(userName: 'Wanda Maximoff', postTitle: 'Invited you to a group', description: 'Westview Neighbors', date: _ago(hours: 8), isRead: true),
  NotificationItem(userName: 'Thor Odinson', avatarPath: _net('thor'), postTitle: 'Reacted to your comment', description: '"Another!"', date: _ago(hours: 12), isRead: true),
  NotificationItem(userName: 'INF248 Group', avatarPath: _net('inf248'), postTitle: 'New announcement', description: 'Lab Activity 3A has been posted', date: _ago(days: 1), isRead: true),
  NotificationItem(userName: 'Clint Barton', imagePath: _myAvatar, numOfLikes: 120, avatarPath: _net('clint'), postTitle: 'Liked your photo', description: 'Profile picture', date: _ago(days: 1), isRead: true),
  NotificationItem(userName: 'Sam Wilson', postTitle: 'Commented on your post', description: '"On your left."', date: _ago(days: 2), isRead: true),
  NotificationItem(userName: 'Bucky Barnes', avatarPath: _net('bucky'), postTitle: 'Accepted your friend request', description: 'You are now friends', date: _ago(days: 2), isRead: true),
  NotificationItem(userName: 'Carol Danvers', avatarPath: _net('carol'), postTitle: 'Went live', description: 'Higher, further, faster', date: _ago(days: 3), isRead: true),
  NotificationItem(userName: 'Stephen Strange', avatarPath: _net('strange'), postTitle: 'Shared a memory', description: '14,000,605 futures ago', date: _ago(days: 3), isRead: true),
  NotificationItem(userName: "T'Challa", postTitle: 'Reacted to your post', description: 'Wakanda Forever', date: _ago(days: 4), isRead: true),
  NotificationItem(userName: 'Scott Lang', imagePath: _net('quantum', 800, 600), numOfLikes: 19, avatarPath: _net('scott'), postTitle: 'Tagged you in a photo', description: 'Quantum realm selfie', date: _ago(days: 5), isRead: true),
  NotificationItem(userName: 'Hope van Dyne', avatarPath: _net('hope'), postTitle: 'Commented on a photo', description: '"Scott, stop."', date: _ago(days: 6), isRead: true),
  NotificationItem(userName: 'Nick Fury', avatarPath: _net('fury'), postTitle: 'Invited you to an event', description: 'Avengers Initiative briefing', date: _ago(days: 8), isRead: true),
  NotificationItem(userName: 'Monciverse', avatarPath: _myAvatar, postTitle: 'Welcome to Monciverse!', description: 'Complete your profile to get started', date: _ago(days: 25), isRead: true),
];

/// Enhancement 3: posts on my profile wall, shown with the same PostCard.
final List<Post> profilePosts = [
  posts.last,
  Post(
    userName: profile.fullName,
    avatarPath: profile.avatarPath,
    content: 'Monciverse now has notifications and 10 posts. Lab 2A done!',
    date: _ago(days: 5),
    numOfLikes: 64,
    numOfComments: 7,
    numOfShares: 1,
    hasPlaceholder: true,
  ),
  Post(
    userName: profile.fullName,
    avatarPath: profile.avatarPath,
    content: 'Changed my profile picture.',
    date: _ago(days: 12),
    numOfLikes: 120,
    numOfComments: 18,
    numOfShares: 0,
    imagePath: _myAvatar,
  ),
  Post(
    userName: profile.fullName,
    avatarPath: profile.avatarPath,
    content: 'Hello, Monciverse! First post. 👋',
    date: _ago(days: 30),
    numOfLikes: 35,
    numOfComments: 4,
  ),
];

/// Enhancement 4: About tab entries.
const List<AboutEntry> aboutEntries = [
  AboutEntry(Icons.badge_outlined, 'Moncito Glenn Hernandez', 'Full name'),
  AboutEntry(Icons.school_outlined, 'Studies at National University', 'Philippines'),
  AboutEntry(Icons.class_outlined, 'Section INF248', 'Mobile Programming'),
  AboutEntry(Icons.code, 'Builds apps with Flutter and Dart', 'Creator of Monciverse'),
  AboutEntry(Icons.home_outlined, 'Lives in the Philippines'),
  AboutEntry(Icons.link, 'github.com/Moncito', 'GitHub'),
  AboutEntry(Icons.calendar_month_outlined, 'Joined Monciverse', 'November 2026'),
];

/// Enhancement 5: photos for the GridView (network images; the last one is
/// broken on purpose to show the fallback).
final List<String> profilePhotos = [
  _myAvatar,
  _ironMan,
  for (int i = 1; i <= 15; i++) _net('moncito-photo-$i', 400, 400),
  'https://invalid.example/photo.jpg',
];
