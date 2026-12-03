import 'package:flutter_bloc/flutter_bloc.dart';

import '../../models/onboarding_goal_model.dart';
import 'onboarding_goals_event.dart';
import 'onboarding_goals_state.dart';

/// Controller (BLoC) managing multi-select onboarding goals.
class OnboardingGoalsBloc
    extends Bloc<OnboardingGoalsEvent, OnboardingGoalsState> {
  OnboardingGoalsBloc()
      : super(
          const OnboardingGoalsState(
            goals: _defaultGoals,
            selectedIds: {'quran', 'pray', 'dhikr'},
          ),
        ) {
    on<OnboardingGoalToggled>(_onGoalToggled);
  }

  static const List<OnboardingGoalModel> _defaultGoals = [
    OnboardingGoalModel(
      id: 'quran',
      title: 'Read the Quran',
      subtitle: 'Text, translation, audio',
    ),
    OnboardingGoalModel(
      id: 'pray',
      title: 'Pray on time',
      subtitle: 'Adhan, Qibla, tracker',
    ),
    OnboardingGoalModel(
      id: 'memorise',
      title: 'Memorise',
      subtitle: 'Hifz plans and tests',
    ),
    OnboardingGoalModel(
      id: 'dhikr',
      title: 'Dhikr and duas',
      subtitle: 'Daily adhkar, tasbih',
    ),
    OnboardingGoalModel(
      id: 'learn',
      title: 'Learn',
      subtitle: 'Courses and quizzes',
    ),
    OnboardingGoalModel(
      id: 'stories',
      title: 'Stories and family',
      subtitle: 'Prophets, Seerah, kids',
    ),
  ];

  void _onGoalToggled(
    OnboardingGoalToggled event,
    Emitter<OnboardingGoalsState> emit,
  ) {
    final updated = Set<String>.from(state.selectedIds);
    if (!updated.add(event.goalId)) {
      updated.remove(event.goalId);
    }
    emit(state.copyWith(selectedIds: updated));
  }
}
