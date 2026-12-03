import 'package:equatable/equatable.dart';

/// Data model representing the onboarding quick tour state.
class QuickTourModel extends Equatable {
  const QuickTourModel({
    required this.tips,
    this.isCompleted = false,
  });

  final List<String> tips;
  final bool isCompleted;

  QuickTourModel copyWith({List<String>? tips, bool? isCompleted}) {
    return QuickTourModel(
      tips: tips ?? this.tips,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }

  @override
  List<Object> get props => [tips, isCompleted];
}
