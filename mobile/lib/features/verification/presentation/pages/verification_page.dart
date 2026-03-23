import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mobile/app/providers/app_session_provider.dart';
import 'package:mobile/features/home/presentation/pages/home_page.dart';
import 'package:mobile/features/verification/presentation/providers/verification_provider.dart';
import 'package:mobile/features/verification/presentation/state/verification_state.dart';
import 'package:mobile/features/verification/presentation/widgets/motion_verification_empty_state.dart';
import 'package:mobile/features/verification/presentation/widgets/motion_verification_ready_state.dart';
import 'package:mobile/features/verification/presentation/widgets/photo_verification_empty_state.dart';
import 'package:mobile/features/verification/presentation/widgets/photo_verification_ready_state.dart';

class VerificationPage extends ConsumerWidget {
  const VerificationPage({super.key});

  static const String routeName = 'verification';
  static const String routePath = '/verification';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final verificationState = ref.watch(verificationProvider);
    final notifier = ref.read(verificationProvider.notifier);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Doğrulama'),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: <Widget>[
              Text(
                'Uyandığını doğrula',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 10),
              Text(
                'Aşağıdaki yöntemlerden biriyle bugünkü uyanışını doğrula.',
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              const SizedBox(height: 20),
              SegmentedButton<VerificationTab>(
                segments: const <ButtonSegment<VerificationTab>>[
                  ButtonSegment<VerificationTab>(
                    value: VerificationTab.photo,
                    label: Text('Fotoğraf'),
                    icon: Icon(Icons.add_a_photo_outlined),
                  ),
                  ButtonSegment<VerificationTab>(
                    value: VerificationTab.motion,
                    label: Text('Hareket'),
                    icon: Icon(Icons.vibration_rounded),
                  ),
                ],
                selected: <VerificationTab>{verificationState.selectedTab},
                onSelectionChanged: (Set<VerificationTab> selection) {
                  notifier.selectTab(selection.first);
                },
              ),
              const SizedBox(height: 24),
              Expanded(
                child: Center(
                  child: switch (verificationState.selectedTab) {
                    VerificationTab.photo => verificationState.photoCaptured
                        ? const PhotoVerificationReadyState()
                        : PhotoVerificationEmptyState(
                            onCapture: notifier.capturePhoto,
                          ),
                    VerificationTab.motion => verificationState.motionCompleted
                        ? const MotionVerificationReadyState()
                        : MotionVerificationEmptyState(
                            onStart: notifier.completeMotion,
                          ),
                  },
                ),
              ),
              const SizedBox(height: 18),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: verificationState.canVerify
                      ? () {
                          ref
                              .read(appSessionProvider.notifier)
                              .completeTodayVerification();
                          notifier.reset();
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text(
                                'Doğrulama tamamlandı. Bugün kaydedildi.',
                              ),
                            ),
                          );
                          context.go(HomePage.routePath);
                        }
                      : null,
                  child: const Text('Doğrula'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
