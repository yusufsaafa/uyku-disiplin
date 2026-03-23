import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mobile/app/providers/app_session_provider.dart';
import 'package:mobile/app/theme/app_colors.dart';
import 'package:mobile/features/auth/presentation/pages/sign_in_page.dart';
import 'package:mobile/features/science/presentation/pages/science_page.dart';
import 'package:mobile/features/settings/presentation/widgets/settings_group_card.dart';
import 'package:mobile/features/settings/presentation/widgets/settings_nav_tile.dart';
import 'package:mobile/features/settings/presentation/widgets/settings_switch_tile.dart';

class SettingsPage extends ConsumerStatefulWidget {
  const SettingsPage({super.key});

  static const String routeName = 'settings';
  static const String routePath = '/settings';

  @override
  ConsumerState<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends ConsumerState<SettingsPage> {
  bool _alarmNotifications = true;
  bool _reminders = true;
  bool _successNotifications = false;

  @override
  Widget build(BuildContext context) {
    final session = ref.watch(appSessionProvider);
    const String email = 'yusuf@example.com';

    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                'Notifications',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 12),
              SettingsGroupCard(
                children: <Widget>[
                  SettingsSwitchTile(
                    icon: Icons.alarm_rounded,
                    title: 'Alarm notifications',
                    value: _alarmNotifications,
                    onChanged: (bool value) {
                      setState(() => _alarmNotifications = value);
                    },
                  ),
                  SettingsSwitchTile(
                    icon: Icons.notifications_active_rounded,
                    title: 'Reminders',
                    value: _reminders,
                    onChanged: (bool value) {
                      setState(() => _reminders = value);
                    },
                  ),
                  SettingsSwitchTile(
                    icon: Icons.celebration_rounded,
                    title: 'Success notifications',
                    value: _successNotifications,
                    showDivider: false,
                    onChanged: (bool value) {
                      setState(() => _successNotifications = value);
                    },
                  ),
                ],
              ),
              const SizedBox(height: 22),
              Text(
                'Explore',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 12),
              SettingsGroupCard(
                children: <Widget>[
                  SettingsNavTile(
                    icon: Icons.language_rounded,
                    title: 'Language selection',
                    subtitle: 'English',
                    onTap: () =>
                        _showPlaceholder(context, 'Language selection'),
                  ),
                  SettingsNavTile(
                    icon: Icons.science_rounded,
                    title: 'Our scientific approach',
                    onTap: () => context.push(SciencePage.routePath),
                  ),
                  SettingsNavTile(
                    icon: Icons.privacy_tip_rounded,
                    title: 'Legal & Privacy',
                    onTap: () => _showPlaceholder(context, 'Legal & Privacy'),
                  ),
                  SettingsNavTile(
                    icon: Icons.support_agent_rounded,
                    title: 'Support',
                    showDivider: false,
                    onTap: () => _showPlaceholder(context, 'Support'),
                  ),
                ],
              ),
              const SizedBox(height: 22),
              Text(
                'Account',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 12),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: AppColors.border),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      'Signed in email',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      session.isAuthenticated ? email : 'Not signed in',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 14),
                    const Divider(height: 1),
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: const Icon(
                        Icons.edit_outlined,
                        color: AppColors.primaryDark,
                      ),
                      title: const Text('Edit account'),
                      trailing: const Icon(
                        Icons.chevron_right_rounded,
                        color: AppColors.textSecondary,
                      ),
                      onTap: () => _showPlaceholder(context, 'Edit account'),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 28),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: () {
                    ref.read(appSessionProvider.notifier).signOut();
                    context.go(SignInPage.routePath);
                  },
                  icon: const Icon(
                    Icons.logout_rounded,
                    color: Colors.redAccent,
                  ),
                  label: const Text(
                    'Log out',
                    style: TextStyle(color: Colors.redAccent),
                  ),
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: Color(0xFFF0C7C7)),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showPlaceholder(BuildContext context, String label) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$label is not wired yet.'),
      ),
    );
  }
}
