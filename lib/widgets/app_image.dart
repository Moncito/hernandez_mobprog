import 'package:material_ui/material_ui.dart';
import 'package:hernandez_mobprog/constants.dart';

bool isNetworkPath(String path) =>
    path.startsWith('http://') || path.startsWith('https://');

/// Shows an asset image or a network image from the same [path].
/// Falls back to [fallback] when the path is empty or the image fails to load.
class AppImage extends StatelessWidget {
  final String? path;
  final double? width;
  final double? height;
  final BoxFit fit;
  final Widget fallback;

  const AppImage({
    super.key,
    required this.path,
    required this.fallback,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
  });

  @override
  Widget build(BuildContext context) {
    final p = path?.trim() ?? '';
    if (p.isEmpty) return fallback;

    Widget onError(BuildContext context, Object error, StackTrace? stack) =>
        fallback;

    if (isNetworkPath(p)) {
      return Image.network(
        p,
        width: width,
        height: height,
        fit: fit,
        errorBuilder: onError,
        loadingBuilder: (context, child, progress) => progress == null
            ? child
            : Container(
                width: width,
                height: height,
                color: fbLightPrimary.withValues(alpha: 0.3),
              ),
      );
    }
    return Image.asset(
      p,
      width: width,
      height: height,
      fit: fit,
      errorBuilder: onError,
    );
  }
}

/// Round profile picture that accepts an asset or network path.
/// Shows the user's initials when there is no picture, or [fallbackIcon]
/// when one is given.
class AppAvatar extends StatelessWidget {
  final String? path;
  final String name;
  final double radius;
  final IconData? fallbackIcon;

  const AppAvatar({
    super.key,
    required this.path,
    required this.name,
    this.radius = 20,
    this.fallbackIcon,
  });

  String get _initials {
    final parts = name.trim().split(RegExp(r'\s+')).where((w) => w.isNotEmpty);
    if (parts.isEmpty) return '?';
    final first = parts.first[0];
    final last = parts.length > 1 ? parts.last[0] : '';
    return (first + last).toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    final fallback = Container(
      width: radius * 2,
      height: radius * 2,
      color: fallbackIcon != null ? fbLightPrimary : fbSecondary,
      alignment: Alignment.center,
      child: fallbackIcon != null
          ? Icon(fallbackIcon, color: fbSecondary, size: radius * 1.2)
          : Text(
              _initials,
              style: TextStyle(
                color: fbTextColorWhite,
                fontWeight: FontWeight.bold,
                fontSize: radius * 0.7,
              ),
            ),
    );

    return ClipOval(
      child: AppImage(
        path: path,
        width: radius * 2,
        height: radius * 2,
        fallback: fallback,
      ),
    );
  }
}
