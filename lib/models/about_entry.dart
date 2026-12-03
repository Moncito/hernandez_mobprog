import 'package:material_ui/material_ui.dart';

/// One line in the About tab: an icon, a title and an optional detail.
class AboutEntry {
  final IconData icon;
  final String title;
  final String? detail;

  const AboutEntry(this.icon, this.title, [this.detail]);
}
