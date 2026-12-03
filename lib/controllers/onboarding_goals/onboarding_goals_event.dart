import 'package:equatable/equatable.dart';

/// Events handled by [OnboardingGoalsBloc].
sealed class OnboardingGoalsEvent extends Equatable {
  const OnboardingGoalsEvent();

  @override
  List<Object> get props => [];
}

/// Toggles selection of a goal by its [goalId].
final class OnboardingGoalToggled extends OnboardingGoalsEvent {
  const OnboardingGoalToggled(this.goalId);

  final String goalId;

  @override
  List<Object> get props => [goalId];
}
