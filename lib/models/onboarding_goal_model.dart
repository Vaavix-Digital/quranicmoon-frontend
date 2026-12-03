import 'package:equatable/equatable.dart';

/// Data model representing a selectable onboarding goal.
class OnboardingGoalModel extends Equatable {
  const OnboardingGoalModel({
    required this.id,
    required this.title,
    required this.subtitle,
  });

  final String id;
  final String title;
  final String subtitle;

  @override
  List<Object> get props => [id, title, subtitle];
}
