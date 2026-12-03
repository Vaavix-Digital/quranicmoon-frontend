import 'package:equatable/equatable.dart';

import '../../models/age_gate_model.dart';

/// State emitted by [AgeGateBloc], wrapping [AgeGateModel].
final class AgeGateState extends Equatable {
  const AgeGateState({required this.ageGate});

  final AgeGateModel ageGate;

  AgeGateState copyWith({AgeGateModel? ageGate}) {
    return AgeGateState(ageGate: ageGate ?? this.ageGate);
  }

  @override
  List<Object> get props => [ageGate];
}
