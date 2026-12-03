import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../controllers/onboarding_goals/onboarding_goals_bloc.dart';
import '../../controllers/onboarding_goals/onboarding_goals_event.dart';
import '../../controllers/onboarding_goals/onboarding_goals_state.dart';
import '../../core/theme/app_theme.dart';
import '../location_permission/location_permission_view.dart';
import 'widgets/goal_option_card.dart';

/// Onboarding "What brings you here?" goal selection UI screen.
class OnboardingGoalsView extends StatelessWidget {
  const OnboardingGoalsView({super.key});

  static const Map<String, IconData> _goalIcons = {
    'quran': Icons.menu_book_outlined,
    'pray': Icons.access_time,
    'memorise': Icons.star_outline,
    'dhikr': Icons.grain,
    'learn': Icons.school_outlined,
    'stories': Icons.nightlight_outlined,
  };

  void _navigateNext(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => const LocationPermissionView(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.creamBackground,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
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
                  const SizedBox(width: 14),
                  Expanded(
                    child: Row(
                      children: List.generate(5, (index) {
                        final isActive = index < 2;
                        return Expanded(
                          child: Container(
                            height: 3.5,
                            margin: EdgeInsets.only(right: index < 4 ? 6 : 0),
                            decoration: BoxDecoration(
                              color: isActive
                                  ? AppTheme.primaryGreen
                                  : const Color(0xFFDFDDD4),
                              borderRadius: BorderRadius.circular(2),
                            ),
                          ),
                        );
                      }),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 22),
              const Text(
                'What brings you here?',
                style: TextStyle(
                  fontFamily: 'serif',
                  fontSize: 27,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.textPrimary,
                  letterSpacing: -0.2,
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'Pick all that apply. We will shape your home screen around them.',
                style: TextStyle(
                  fontSize: 14,
                  height: 1.4,
                  color: AppTheme.textSecondary,
                ),
              ),
              const SizedBox(height: 20),
              Expanded(
                child: BlocBuilder<OnboardingGoalsBloc, OnboardingGoalsState>(
                  builder: (context, state) {
                    return GridView.builder(
                      itemCount: state.goals.length,
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                        childAspectRatio: 1.25,
                      ),
                      itemBuilder: (context, index) {
                        final goal = state.goals[index];
                        final isSelected = state.selectedIds.contains(goal.id);
                        return GoalOptionCard(
                          goal: goal,
                          icon: _goalIcons[goal.id] ?? Icons.circle_outlined,
                          isSelected: isSelected,
                          onTap: () => context
                              .read<OnboardingGoalsBloc>()
                              .add(OnboardingGoalToggled(goal.id)),
                        );
                      },
                    );
                  },
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                height: 54,
                child: FilledButton(
                  onPressed: () => _navigateNext(context),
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
              const SizedBox(height: 4),
              TextButton(
                onPressed: () => _navigateNext(context),
                style: TextButton.styleFrom(
                  foregroundColor: AppTheme.textSecondary,
                  textStyle: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                child: const Text('Skip for now'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
