import 'package:flutter_bloc/flutter_bloc.dart';

import '../../models/age_gate_model.dart';
import 'age_gate_event.dart';
import 'age_gate_state.dart';

/// Controller (BLoC) managing age-gate selection state.
class AgeGateBloc extends Bloc<AgeGateEvent, AgeGateState> {
  AgeGateBloc() : super(const AgeGateState(ageGate: AgeGateModel())) {
    on<AgeGroupSelected>(_onGroupSelected);
  }

  void _onGroupSelected(
    AgeGroupSelected event,
    Emitter<AgeGateState> emit,
  ) {
    emit(
      state.copyWith(
        ageGate: state.ageGate.copyWith(selectedGroup: event.group),
      ),
    );
  }
}
