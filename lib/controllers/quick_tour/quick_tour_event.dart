import 'package:equatable/equatable.dart';

/// Events handled by [QuickTourBloc].
sealed class QuickTourEvent extends Equatable {
  const QuickTourEvent();

  @override
  List<Object> get props => [];
}

/// Marks the quick tour as completed or skipped.
final class QuickTourCompleted extends QuickTourEvent {
  const QuickTourCompleted();
}
