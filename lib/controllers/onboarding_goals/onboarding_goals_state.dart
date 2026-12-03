import 'package:equatable/equatable.dart';

import '../../models/onboarding_goal_model.dart';

/// State emitted by [OnboardingGoalsBloc].
final class OnboardingGoalsState extends Equatable {
  const OnboardingGoalsState({
    required this.goals,
    required this.selectedIds,
  });

  final List<OnboardingGoalModel> goals;
  final Set<String> selectedIds;

  OnboardingGoalsState copyWith({
    List<OnboardingGoalModel>? goals,
    Set<String>? selectedIds,
  }) {
    return OnboardingGoalsState(
      goals: goals ?? this.goals,
      selectedIds: selectedIds ?? this.selectedIds,
    );
  }

  @override
  List<Object> get props => [goals, selectedIds];
}
