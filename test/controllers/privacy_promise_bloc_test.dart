import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quaranicmoon/controllers/privacy_promise/privacy_promise_bloc.dart';
import 'package:quaranicmoon/controllers/privacy_promise/privacy_promise_event.dart';
import 'package:quaranicmoon/controllers/privacy_promise/privacy_promise_state.dart';
import 'package:quaranicmoon/models/privacy_promise_model.dart';

void main() {
  group('PrivacyPromiseBloc', () {
    test('initial state has helpImproveApp true and personalisedAds false', () {
      final bloc = PrivacyPromiseBloc();
      expect(bloc.state.preferences.helpImproveApp, isTrue);
      expect(bloc.state.preferences.personalisedAds, isFalse);
      bloc.close();
    });

    blocTest<PrivacyPromiseBloc, PrivacyPromiseState>(
      'updates helpImproveApp when HelpImproveAppToggled is added',
      build: PrivacyPromiseBloc.new,
      act: (bloc) => bloc.add(const HelpImproveAppToggled(false)),
      expect: () => const [
        PrivacyPromiseState(
          preferences: PrivacyPromiseModel(
            helpImproveApp: false,
            personalisedAds: false,
          ),
        ),
      ],
    );

    blocTest<PrivacyPromiseBloc, PrivacyPromiseState>(
      'updates personalisedAds when PersonalisedAdsToggled is added',
      build: PrivacyPromiseBloc.new,
      act: (bloc) => bloc.add(const PersonalisedAdsToggled(true)),
      expect: () => const [
        PrivacyPromiseState(
          preferences: PrivacyPromiseModel(
            helpImproveApp: true,
            personalisedAds: true,
          ),
        ),
      ],
    );
  });
}
