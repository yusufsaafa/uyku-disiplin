import 'package:flutter/material.dart';
import 'package:mobile/app/theme/app_colors.dart';

class AuthFormShell extends StatelessWidget {
  const AuthFormShell({
    super.key,
    required this.title,
    required this.subtitle,
    required this.formFields,
    required this.primaryButtonLabel,
    required this.onPrimaryPressed,
    required this.footer,
  });

  final String title;
  final String subtitle;
  final Widget formFields;
  final String primaryButtonLabel;
  final VoidCallback onPrimaryPressed;
  final Widget footer;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 20, 24, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Container(
                width: 72,
                height: 72,
                decoration: BoxDecoration(
                  color: AppColors.selectedCard,
                  borderRadius: BorderRadius.circular(24),
                ),
                alignment: Alignment.center,
                child: const Icon(
                  Icons.nights_stay_rounded,
                  color: AppColors.primaryDark,
                  size: 34,
                ),
              ),
              const SizedBox(height: 28),
              Text(
                title,
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 12),
              Text(
                subtitle,
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              const SizedBox(height: 28),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(28),
                  border: Border.all(color: AppColors.border),
                ),
                child: Column(
                  children: <Widget>[
                    formFields,
                    const SizedBox(height: 24),
                    ElevatedButton(
                      onPressed: onPrimaryPressed,
                      child: Text(primaryButtonLabel),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              Center(child: footer),
            ],
          ),
        ),
      ),
    );
  }
}
