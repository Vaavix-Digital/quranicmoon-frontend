import 'package:equatable/equatable.dart';

import '../../models/age_gate_model.dart';

/// Events handled by [AgeGateBloc].
sealed class AgeGateEvent extends Equatable {
  const AgeGateEvent();

  @override
  List<Object> get props => [];
}

/// Selects an [AgeGroup] option.
final class AgeGroupSelected extends AgeGateEvent {
  const AgeGroupSelected(this.group);

  final AgeGroup group;

  @override
  List<Object> get props => [group];
}
