import 'package:flutter/material.dart';
import 'package:mobile/features/onboarding/presentation/widgets/info_card.dart';
import 'package:mobile/features/science/presentation/widgets/science_section_card.dart';

class SciencePage extends StatelessWidget {
  const SciencePage({super.key});

  static const String routeName = 'science';
  static const String routePath = '/science';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Science'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
          child: Column(
            children: const <Widget>[
              ScienceSectionCard(
                title: 'Loss aversion',
                body:
                    'People work harder to avoid a loss than to chase an equal gain. The wallet mechanic uses that asymmetry to make tomorrow morning feel more real tonight.',
                icon: Icons.trending_down_rounded,
              ),
              SizedBox(height: 14),
              ScienceSectionCard(
                title: 'Accountability',
                body:
                    'A verification step makes the plan observable. That turns a vague intention into a concrete commitment with a measurable outcome.',
                icon: Icons.fact_check_rounded,
              ),
              SizedBox(height: 14),
              ScienceSectionCard(
                title: 'Gradual adaptation',
                body:
                    'Your circadian rhythm resists abrupt changes. Weekly step-down targets reduce friction and improve the odds that the new wake time sticks.',
                icon: Icons.stacked_line_chart_rounded,
              ),
              SizedBox(height: 18),
              InfoCard(
                icon: Icons.info_outline_rounded,
                title: 'Important limitation',
                message:
                    'Behavioral pressure works best when the target is realistic. If the plan is too aggressive, the system becomes noise instead of useful accountability.',
                isWarning: true,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
