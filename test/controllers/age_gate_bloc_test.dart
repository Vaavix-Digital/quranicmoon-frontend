import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quaranicmoon/controllers/age_gate/age_gate_bloc.dart';
import 'package:quaranicmoon/controllers/age_gate/age_gate_event.dart';
import 'package:quaranicmoon/controllers/age_gate/age_gate_state.dart';
import 'package:quaranicmoon/models/age_gate_model.dart';

void main() {
  group('AgeGateBloc', () {
    test('initial state has null selectedGroup', () {
      final bloc = AgeGateBloc();
      expect(bloc.state.ageGate.selectedGroup, isNull);
      bloc.close();
    });

    blocTest<AgeGateBloc, AgeGateState>(
      'updates selectedGroup when AgeGroupSelected is added',
      build: AgeGateBloc.new,
      act: (bloc) => bloc.add(const AgeGroupSelected(AgeGroup.ofAge)),
      expect: () => const [
        AgeGateState(ageGate: AgeGateModel(selectedGroup: AgeGroup.ofAge)),
      ],
    );
  });
}
