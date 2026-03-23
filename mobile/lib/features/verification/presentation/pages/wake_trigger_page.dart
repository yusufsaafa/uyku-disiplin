import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:mobile/features/verification/presentation/pages/verification_page.dart';

class WakeTriggerPage extends StatelessWidget {
  const WakeTriggerPage({super.key});

  static const String routeName = 'wake-trigger';
  static const String routePath = '/verification/trigger';

  @override
  Widget build(BuildContext context) {
    final DateTime now = DateTime.now();
    final DateFormat timeFormat = DateFormat('HH:mm');
    final DateFormat dateFormat = DateFormat('d MMMM, EEEE');

    return Scaffold(
      backgroundColor: const Color(0xFF081413),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 20, 24, 28),
          child: Column(
            children: <Widget>[
              Align(
                alignment: Alignment.topLeft,
                child: IconButton(
                  onPressed: () => context.pop(),
                  icon: const Icon(
                    Icons.close_rounded,
                    color: Colors.white70,
                  ),
                ),
              ),
              const Spacer(),
              Text(
                timeFormat.format(now),
                style: Theme.of(context).textTheme.displayLarge?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                    ),
              ),
              const SizedBox(height: 12),
              Text(
                dateFormat.format(now),
                style: Theme.of(
                  context,
                ).textTheme.bodyLarge?.copyWith(color: Colors.white70),
              ),
              const SizedBox(height: 30),
              Text(
                'Kalk.',
                style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                      color: Colors.white,
                      fontSize: 48,
                    ),
              ),
              const SizedBox(height: 16),
              Text(
                'Bugünün doğrulamasını tamamlayarak planını koru.',
                textAlign: TextAlign.center,
                style: Theme.of(
                  context,
                ).textTheme.bodyLarge?.copyWith(color: Colors.white70),
              ),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => context.push(VerificationPage.routePath),
                  child: const Text('Doğrula'),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                'Kalan süre: 07:43',
                style: Theme.of(
                  context,
                ).textTheme.bodyMedium?.copyWith(color: Colors.white60),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
