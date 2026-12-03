import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quaranicmoon/controllers/auth_onboarding/auth_onboarding_bloc.dart';
import 'package:quaranicmoon/controllers/auth_onboarding/auth_onboarding_event.dart';
import 'package:quaranicmoon/controllers/auth_onboarding/auth_onboarding_state.dart';
import 'package:quaranicmoon/models/auth_onboarding_model.dart';

void main() {
  group('AuthOnboardingBloc', () {
    test('initial state has empty email, password, and isGuest false', () {
      final bloc = AuthOnboardingBloc();
      expect(bloc.state.auth, const AuthOnboardingModel());
      bloc.close();
    });

    blocTest<AuthOnboardingBloc, AuthOnboardingState>(
      'updates email when AuthEmailChanged is added',
      build: AuthOnboardingBloc.new,
      act: (bloc) => bloc.add(const AuthEmailChanged('user@example.com')),
      expect: () => const [
        AuthOnboardingState(
          auth: AuthOnboardingModel(email: 'user@example.com'),
        ),
      ],
    );

    blocTest<AuthOnboardingBloc, AuthOnboardingState>(
      'sets isGuest true when AuthContinuedAsGuest is added',
      build: AuthOnboardingBloc.new,
      act: (bloc) => bloc.add(const AuthContinuedAsGuest()),
      expect: () => const [
        AuthOnboardingState(auth: AuthOnboardingModel(isGuest: true)),
      ],
    );
  });
}
