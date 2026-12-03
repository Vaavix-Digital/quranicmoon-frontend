import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quaranicmoon/controllers/ad_choices/ad_choices_bloc.dart';
import 'package:quaranicmoon/controllers/ad_choices/ad_choices_event.dart';
import 'package:quaranicmoon/controllers/ad_choices/ad_choices_state.dart';
import 'package:quaranicmoon/models/ad_choices_model.dart';

void main() {
  group('AdChoicesBloc', () {
    test('initial state has AdConsentChoice.undecided', () {
      final bloc = AdChoicesBloc();
      expect(bloc.state.adChoices.choice, AdConsentChoice.undecided);
      bloc.close();
    });

    blocTest<AdChoicesBloc, AdChoicesState>(
      'emits accepted when AdConsentAccepted is added',
      build: AdChoicesBloc.new,
      act: (bloc) => bloc.add(const AdConsentAccepted()),
      expect: () => const [
        AdChoicesState(
          adChoices: AdChoicesModel(choice: AdConsentChoice.accepted),
        ),
      ],
    );

    blocTest<AdChoicesBloc, AdChoicesState>(
      'emits rejected when AdConsentRejected is added',
      build: AdChoicesBloc.new,
      act: (bloc) => bloc.add(const AdConsentRejected()),
      expect: () => const [
        AdChoicesState(
          adChoices: AdChoicesModel(choice: AdConsentChoice.rejected),
        ),
      ],
    );

    blocTest<AdChoicesBloc, AdChoicesState>(
      'emits managing when AdConsentManageRequested is added',
      build: AdChoicesBloc.new,
      act: (bloc) => bloc.add(const AdConsentManageRequested()),
      expect: () => const [
        AdChoicesState(
          adChoices: AdChoicesModel(choice: AdConsentChoice.managing),
        ),
      ],
    );
  });
}
