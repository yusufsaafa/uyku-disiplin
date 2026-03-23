import 'package:flutter/material.dart';
import 'package:mobile/app/theme/app_colors.dart';

class SettingsSwitchTile extends StatelessWidget {
  const SettingsSwitchTile({
    super.key,
    required this.icon,
    required this.title,
    required this.value,
    required this.onChanged,
    this.showDivider = true,
  });

  final IconData icon;
  final String title;
  final bool value;
  final ValueChanged<bool> onChanged;
  final bool showDivider;

  @override
  Widget build(BuildContext context) {
    final Widget tile = SwitchListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 4),
      secondary: Icon(icon, color: AppColors.primaryDark),
      title: Text(title),
      value: value,
      onChanged: onChanged,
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
