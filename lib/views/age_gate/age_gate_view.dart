import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../controllers/age_gate/age_gate_bloc.dart';
import '../../controllers/age_gate/age_gate_event.dart';
import '../../controllers/age_gate/age_gate_state.dart';
import '../../core/theme/app_theme.dart';
import '../../models/age_gate_model.dart';
import '../privacy_promise/privacy_promise_view.dart';
import 'widgets/age_option_card.dart';

/// Onboarding age confirmation UI screen.
class AgeGateView extends StatelessWidget {
  const AgeGateView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.creamBackground,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Material(
                    color: Colors.white,
                    shape: const CircleBorder(
                      side: BorderSide(color: AppTheme.cardBorder),
                    ),
                    child: InkWell(
                      onTap: () => Navigator.of(context).maybePop(),
                      customBorder: const CircleBorder(),
                      child: const SizedBox(
                        width: 42,
                        height: 42,
                        child: Icon(
                          Icons.chevron_left,
                          color: AppTheme.textPrimary,
                        ),
                      ),
                    ),
                  ),
                  const Expanded(
                    child: Column(
                      children: [
                        Text(
                          'Your age',
                          style: TextStyle(
                            fontFamily: 'serif',
                            fontSize: 22,
                            fontWeight: FontWeight.w700,
                            color: AppTheme.textPrimary,
                          ),
                        ),
                        SizedBox(height: 2),
                        Text(
                          'One quick question',
                          style: TextStyle(
                            fontSize: 13,
                            color: AppTheme.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 42),
                ],
              ),
              const SizedBox(height: 24),
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: AppTheme.cardBorder),
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Confirm your age',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: AppTheme.textPrimary,
                      ),
                    ),
                    SizedBox(height: 6),
                    Text(
                      'We ask so we can protect younger users. We do not store your exact birthday.',
                      style: TextStyle(
                        fontSize: 13.5,
                        height: 1.45,
                        color: AppTheme.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              BlocBuilder<AgeGateBloc, AgeGateState>(
                builder: (context, state) {
                  final threshold = state.ageGate.ageThreshold;
                  final selected = state.ageGate.selectedGroup;
                  return Row(
                    children: [
                      Expanded(
                        child: AgeOptionCard(
                          label: 'Under $threshold',
                          isSelected: selected == AgeGroup.underAge,
                          onTap: () => context
                              .read<AgeGateBloc>()
                              .add(const AgeGroupSelected(AgeGroup.underAge)),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: AgeOptionCard(
                          label: '$threshold or older',
                          isSelected: selected == AgeGroup.ofAge,
                          onTap: () => context
                              .read<AgeGateBloc>()
                              .add(const AgeGroupSelected(AgeGroup.ofAge)),
                        ),
                      ),
                    ],
                  );
                },
              ),
              const SizedBox(height: 18),
              SizedBox(
                height: 54,
                child: FilledButton(
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => const PrivacyPromiseView(),
                      ),
                    );
                  },
                  style: FilledButton.styleFrom(
                    backgroundColor: AppTheme.primaryGreen,
                    foregroundColor: Colors.white,
                    shape: const StadiumBorder(),
                    textStyle: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  child: const Text('Continue'),
                ),
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 14,
                ),
                decoration: BoxDecoration(
                  color: AppTheme.selectedTileTint,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Text(
                  'Under-age users are guided to Kids mode with a parent.',
                  style: TextStyle(
                    fontSize: 13,
                    height: 1.4,
                    color: Color(0xFF3E594E),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
