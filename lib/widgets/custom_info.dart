import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hernandez_mobprog/constants.dart';
import 'package:hernandez_mobprog/widgets/app_image.dart';
import 'package:hernandez_mobprog/widgets/custom_text.dart';

/// Reusable info row. Used for notifications and for the About tab.
/// Shows an [icon] when given, otherwise the avatar from [imagePath]
/// (asset or network, with an initials fallback).
/// [onTap] makes the row clickable (null = not clickable, like the About tab).
class CustomInfo extends StatelessWidget {
  final String title;
  final String? subtitle;
  final String? description;
  final String? footer;
  final String? imagePath;
  final IconData? icon;
  final bool highlighted;
  final bool showMenu;
  final VoidCallback? onTap;

  const CustomInfo({
    super.key,
    required this.title,
    this.subtitle,
    this.description,
    this.footer,
    this.imagePath,
    this.icon,
    this.highlighted = false,
    this.showMenu = true,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final Widget leading = icon != null
        ? CircleAvatar(
            radius: 22,
            backgroundColor: fbLightPrimary.withValues(alpha: 0.5),
            child: Icon(icon, color: fbSecondary),
          )
        // Enhancement 2: picture as the icon, person icon if there is no
        // picture (or it fails to load)
        : AppAvatar(
            path: imagePath,
            name: title,
            radius: 25,
            fallbackIcon: Icons.person,
          );

    return Material(
      // Unread notifications get a light highlight, like Facebook.
      // Material (not a colored Container) keeps the tap ripple visible.
      color: highlighted
          ? fbLightPrimary.withValues(alpha: 0.25)
          : Colors.transparent,
      child: ListTile(
        onTap: onTap,
        contentPadding: EdgeInsets.symmetric(
          horizontal: ScreenUtil().setWidth(15),
          vertical: ScreenUtil().setHeight(5),
        ),
        leading: leading,
        title: CustomText(
          text: title,
          fontSize: ScreenUtil().setSp(15),
          color: fbDarkPrimary,
          fontWeight: FontWeight.bold,
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (subtitle != null)
              CustomText(
                text: subtitle!,
                fontSize: ScreenUtil().setSp(12),
                color: fbSecondary,
              ),
            if (description != null)
              CustomText(
                text: description!,
                fontSize: ScreenUtil().setSp(11),
                color: Colors.grey,
              ),
            if (footer != null)
              CustomText(
                text: footer!,
                fontSize: ScreenUtil().setSp(10),
                color: fbPrimary,
              ),
          ],
        ),
        trailing:
            showMenu ? const Icon(Icons.more_horiz, color: fbSecondary) : null,
      ),
    );
  }
}
