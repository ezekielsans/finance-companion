import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

/// "Category Icons" component: 24px icon in a 40px soft-rounded square
/// with a 10% opacity tint of the icon's color.
class CategoryIconBadge extends StatelessWidget {
  final IconData icon;
  final Color color;
  final double size;

  const CategoryIconBadge({
    super.key,
    required this.icon,
    required this.color,
    this.size = 40,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(AppRadius.md),
      ),
      child: Icon(icon, color: color, size: size * 0.55),
    );
  }
}
