import 'package:flutter/material.dart';

class AppIcon extends StatelessWidget {
  final String label;
  final List<Color> background;
  final IconData? icon;
  final Widget? customIcon;
  final double iconSize;
  final VoidCallback onTap;

  const AppIcon({
    super.key,
    required this.label,
    required this.background,
    required this.onTap,
    this.icon,
    this.customIcon,
    this.iconSize = 42,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final tileSize = (width * 0.15).clamp(52.0, 86.0);

    return SizedBox(
      width: width * 0.225,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          GestureDetector(
            onTap: onTap,
            child: Container(
              width: tileSize,
              height: tileSize,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: background,
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(22),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 8,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: Center(
                child: customIcon ??
                    Icon(
                      icon ?? Icons.apps,
                      color: Colors.white,
                      size: iconSize,
                    ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 13,
              shadows: [
                Shadow(
                  color: Colors.black87,
                  blurRadius: 4,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class DockIcon extends StatelessWidget {
  final List<Color> background;
  final IconData? icon;
  final Widget? customIcon;
  final Color iconColor;
  final VoidCallback onTap;

  const DockIcon({
    super.key,
    required this.background,
    required this.onTap,
    this.icon,
    this.customIcon,
    this.iconColor = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    final size = (MediaQuery.sizeOf(context).width * 0.15)
        .clamp(52.0, 82.0);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: background,
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(22),
          boxShadow: const [
            BoxShadow(
              color: Colors.black26,
              blurRadius: 8,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: Center(
          child: customIcon ??
              Icon(
                icon ?? Icons.apps,
                size: size * 0.56,
                color: iconColor,
              ),
        ),
      ),
    );
  }
}

class TikTokLogo extends StatelessWidget {
  const TikTokLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return const Stack(
      alignment: Alignment.center,
      children: [
        Padding(
          padding: EdgeInsets.only(left: 3, top: 2),
          child: Icon(
            Icons.music_note,
            color: Color(0xFF25F4EE),
            size: 49,
          ),
        ),
        Icon(
          Icons.music_note,
          color: Color(0xFFFE2C55),
          size: 45,
        ),
        Icon(
          Icons.music_note,
          color: Colors.white,
          size: 42,
        ),
      ],
    );
  }
}

class ChromeLogo extends StatelessWidget {
  const ChromeLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 49,
      height: 49,
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        gradient: SweepGradient(
          colors: [
            Color(0xFFDB4437),
            Color(0xFFF4B400),
            Color(0xFF0F9D58),
            Color(0xFFDB4437),
          ],
        ),
      ),
      child: Center(
        child: Container(
          width: 23,
          height: 23,
          decoration: BoxDecoration(
            color: const Color(0xFF4285F4),
            shape: BoxShape.circle,
            border: Border.all(
              color: Colors.white,
              width: 2,
            ),
          ),
        ),
      ),
    );
  }
}