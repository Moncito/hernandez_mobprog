import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:hernandez_mobprog/constants.dart';
import 'package:hernandez_mobprog/data/dummy_data.dart';
import 'package:hernandez_mobprog/main.dart';
import 'package:hernandez_mobprog/screens/detail_screen.dart';
import 'package:hernandez_mobprog/widgets/app_image.dart';
import 'package:hernandez_mobprog/widgets/custom_info.dart';
import 'package:hernandez_mobprog/widgets/post_card.dart';

Finder _appBarText(String text) =>
    find.descendant(of: find.byType(AppBar), matching: find.text(text));

/// Bottom navigation icon (notifications also show person icons now).
Finder _navIcon(IconData icon) => find.descendant(
  of: find.byType(BottomNavigationBar),
  matching: find.byIcon(icon),
);

void main() {
  test('dummy data has 10 posts and 20 notifications', () {
    expect(posts.length, 10);
    expect(notifications.length, 20);
  });

  test('formatDate and formatCount', () {
    final now = DateTime(2026, 11, 28, 12);
    expect(
      formatDate(now.subtract(const Duration(minutes: 5)), now: now),
      '5m',
    );
    expect(formatDate(now.subtract(const Duration(hours: 3)), now: now), '3h');
    expect(formatDate(DateTime(2026, 11, 3), now: now), 'November 3, 2026');
    expect(formatCount(999), '999');
    expect(formatCount(1200), '1.2K');
    expect(formatCount(3000), '3K');
  });

  testWidgets('AppBar title changes with the bottom navigation', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MainApp());
    await tester.pumpAndSettle();

    expect(_appBarText(appName), findsOneWidget);
    expect(find.text('Steve Rogers'), findsOneWidget);

    await tester.tap(_navIcon(Icons.notifications));
    await tester.pumpAndSettle();
    expect(_appBarText('Notifications'), findsOneWidget);
    expect(find.byType(CustomInfo), findsWidgets);

    await tester.tap(_navIcon(Icons.person));
    await tester.pumpAndSettle();
    expect(_appBarText(profile.name), findsOneWidget);
  });

  testWidgets('AppAvatar falls back to initials when the path is empty', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: AppAvatar(path: '', name: 'Moncito Hernandez'),
        ),
      ),
    );
    expect(find.text('MH'), findsOneWidget);
  });

  testWidgets('Profile shows my name, About entries and the photo grid', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.625;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const MainApp());
    await tester.pumpAndSettle();
    await tester.tap(_navIcon(Icons.person));
    await tester.pumpAndSettle();

    expect(find.text('Moncito Glenn Hernandez'), findsWidgets);

    await tester.tap(find.text('About'));
    await tester.pumpAndSettle();
    expect(find.text('Studies at National University'), findsOneWidget);

    await tester.tap(find.text('Photos'));
    await tester.pumpAndSettle();
    expect(find.byType(GridView), findsOneWidget);
  });

  testWidgets('Notification and PostCard open DetailScreen; likes increment', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.625;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const MainApp());
    await tester.pumpAndSettle();

    // Enhancement 1: tapping a post card opens its detail screen
    await tester.tap(find.byType(PostCard).first);
    await tester.pumpAndSettle();
    expect(find.byType(DetailScreen), findsOneWidget);
    expect(_appBarText(posts.first.userName), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();

    // Notification opens the detail screen too
    await tester.tap(_navIcon(Icons.notifications));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Tony Stark'));
    await tester.pumpAndSettle();
    expect(find.byType(DetailScreen), findsOneWidget);

    // Enhancement 3: each click adds one like
    expect(find.text('3000'), findsOneWidget);
    await tester.tap(find.text('3000'));
    await tester.pump();
    expect(find.text('3001'), findsOneWidget);
    await tester.tap(find.text('3001'));
    await tester.pump();
    expect(find.text('3002'), findsOneWidget);
  });

  testWidgets('CustomInfo shows a person icon when there is no picture', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: CustomInfo(title: 'Cyrus Robles', imagePath: ''),
        ),
      ),
    );
    expect(find.byIcon(Icons.person), findsOneWidget);
    expect(find.text('CR'), findsNothing);
  });
}
