import 'package:flutter/material.dart';
import 'package:mobile/app/theme/app_colors.dart';

class PhotoVerificationEmptyState extends StatelessWidget {
  const PhotoVerificationEmptyState({
    super.key,
    required this.onCapture,
  });

  final VoidCallback onCapture;

  @override
  Widget build(BuildContext context) {
    return _VerificationCard(
      icon: Icons.add_a_photo_outlined,
      title: 'Anlık bir fotoğraf gerekiyor',
      description:
          'Uyandığını doğrulamak için odanın mevcut halini gösteren hızlı bir fotoğraf çek.',
      buttonLabel: 'Fotoğraf Çek',
      onPressed: onCapture,
    );
  }
}

class _VerificationCard extends StatelessWidget {
  const _VerificationCard({
    required this.icon,
    required this.title,
    required this.description,
    required this.buttonLabel,
    required this.onPressed,
  });

  final IconData icon;
  final String title;
  final String description;
  final String buttonLabel;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        children: <Widget>[
          Container(
            width: 84,
            height: 84,
            decoration: BoxDecoration(
              color: AppColors.selectedCard,
              borderRadius: BorderRadius.circular(24),
            ),
            child: Icon(icon, size: 38, color: AppColors.primaryDark),
          ),
          const SizedBox(height: 20),
          Text(
            title,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 12),
          Text(
            description,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: onPressed,
            child: Text(buttonLabel),
          ),
        ],
      ),
    );
  }
}
