import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mobile/app/providers/app_session_provider.dart';
import 'package:mobile/app/theme/app_colors.dart';
import 'package:mobile/features/onboarding/presentation/state/onboarding_state.dart';
import 'package:mobile/features/wallet/presentation/widgets/wallet_package_card.dart';

class WalletPage extends ConsumerWidget {
  const WalletPage({super.key});

  static const String routeName = 'wallet';
  static const String routePath = '/wallet';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final onboarding = ref.watch(appSessionProvider).onboardingState;
    final int riskPerDay = switch (onboarding.dailyRisk) {
      DailyRisk.low => 8,
      DailyRisk.medium => 14,
      DailyRisk.high => 22,
    };
    final int balance = 160 - (riskPerDay * 2);
    final int commitmentDays = balance ~/ riskPerDay;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Wallet'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: <Color>[
                      AppColors.primary,
                      AppColors.primaryDark,
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Stack(
                  children: [
                    Positioned(
                      right: 0,
                      child: Icon(
                        Icons.wallet_rounded,
                        color: AppColors.selectedCard,
                        size: 80,
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          'Current balance',
                          style:
                              Theme.of(context).textTheme.bodyMedium?.copyWith(
                                    color: Colors.white.withValues(alpha: 0.84),
                                    fontWeight: FontWeight.w700,
                                  ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          '$balance credits',
                          style: Theme.of(context)
                              .textTheme
                              .headlineLarge
                              ?.copyWith(
                                color: Colors.white,
                              ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          'Estimated commitment capacity: $commitmentDays days at $riskPerDay credits/day.',
                          style:
                              Theme.of(context).textTheme.bodyLarge?.copyWith(
                                    color: Colors.white.withValues(alpha: 0.88),
                                  ),
                        ),
                        const SizedBox(height: 12),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.16),
                            borderRadius: BorderRadius.circular(99),
                          ),
                          child: Text(
                            '${onboarding.dailyRisk.label} plan • ${onboarding.verificationMethod.label}',
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              Text(
                'Credit packages',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 14),
              const WalletPackageCard(
                credits: 50,
                price: 'Buy for \$4.99',
                pricePerCredit: '\$0.10',
                highlight: 'Good for testing a lighter commitment setup.',
              ),
              const SizedBox(height: 14),
              const WalletPackageCard(
                credits: 100,
                price: 'Buy for \$8.99',
                pricePerCredit: '\$0.09',
                highlight: 'Best balance for most users building consistency.',
                isPopular: true,
              ),
              const SizedBox(height: 14),
              const WalletPackageCard(
                credits: 250,
                price: 'Buy for \$17.99',
                pricePerCredit: '\$0.07',
                highlight:
                    'Lower unit cost for longer, stricter commitment windows.',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
