import 'package:flutter/material.dart';
import 'package:mobile/app/theme/app_colors.dart';

class MotionVerificationEmptyState extends StatelessWidget {
  const MotionVerificationEmptyState({
    super.key,
    required this.onStart,
  });

  final VoidCallback onStart;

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
            child: const Icon(
              Icons.vibration_rounded,
              size: 40,
              color: AppColors.primaryDark,
            ),
          ),
          const SizedBox(height: 20),
          Text(
            'Telefonu 10 saniye hareket ettir',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 12),
          Text(
            'Yataktan çıktığını göstermek için kısa bir hareket doğrulaması başlat.',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: onStart,
            child: const Text('Başla'),
          ),
        ],
      ),
    );
  }
}
