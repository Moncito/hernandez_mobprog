import 'package:material_ui/material_ui.dart';
import 'package:hernandez_mobprog/constants.dart';
import 'package:hernandez_mobprog/data/dummy_data.dart';
import 'package:hernandez_mobprog/screens/detail_screen.dart';
import 'package:hernandez_mobprog/widgets/custom_info.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemCount: notifications.length,
      separatorBuilder: (context, index) => const Divider(height: 1),
      itemBuilder: (context, index) {
        final n = notifications[index];
        return CustomInfo(
          title: n.userName,
          subtitle: n.postTitle,
          description: n.description,
          footer: formatDate(n.date),
          imagePath: n.avatarPath,
          highlighted: !n.isRead,
          onTap: () => DetailScreen.open(context, n.toPost()),
        );
      },
    );
  }
}
