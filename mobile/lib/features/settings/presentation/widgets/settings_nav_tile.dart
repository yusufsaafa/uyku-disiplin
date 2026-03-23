import 'package:flutter/material.dart';
import 'package:mobile/app/theme/app_colors.dart';

class SettingsNavTile extends StatelessWidget {
  const SettingsNavTile({
    super.key,
    required this.icon,
    required this.title,
    required this.onTap,
    this.subtitle,
    this.showDivider = true,
  });

  final IconData icon;
  final String title;
  final String? subtitle;
  final VoidCallback onTap;
  final bool showDivider;

  @override
  Widget build(BuildContext context) {
    final Widget tile = ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 4),
      leading: Icon(icon, color: AppColors.primaryDark),
      title: Text(title),
      subtitle: subtitle == null ? null : Text(subtitle!),
      trailing: const Icon(
        Icons.chevron_right_rounded,
        color: AppColors.textSecondary,
      ),
      onTap: onTap,
    );

    if (!showDivider) {
      return tile;
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        tile,
        const Divider(height: 1, indent: 18, endIndent: 18),
      ],
    );
  }
}
