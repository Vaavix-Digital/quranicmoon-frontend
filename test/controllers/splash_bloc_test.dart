import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quaranicmoon/controllers/splash/splash_bloc.dart';
import 'package:quaranicmoon/controllers/splash/splash_event.dart';
import 'package:quaranicmoon/controllers/splash/splash_state.dart';
import 'package:quaranicmoon/models/splash_model.dart';

void main() {
  group('SplashBloc', () {
    test('initial state has SplashStatus.initial', () {
      final bloc = SplashBloc(delay: Duration.zero);
      expect(
        bloc.state,
        const SplashState(splash: SplashModel(status: SplashStatus.initial)),
      );
      bloc.close();
    });

    blocTest<SplashBloc, SplashState>(
      'emits loading then ready when SplashStarted is added',
      build: () => SplashBloc(delay: Duration.zero),
      act: (bloc) => bloc.add(const SplashStarted()),
      expect: () => const [
        SplashState(splash: SplashModel(status: SplashStatus.loading)),
        SplashState(splash: SplashModel(status: SplashStatus.ready)),
      ],
    );
  });
}
