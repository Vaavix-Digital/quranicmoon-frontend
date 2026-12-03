import 'package:flutter_bloc/flutter_bloc.dart';

import '../../models/auth_onboarding_model.dart';
import 'auth_onboarding_event.dart';
import 'auth_onboarding_state.dart';

/// Controller (BLoC) managing onboarding account creation / guest selection.
class AuthOnboardingBloc
    extends Bloc<AuthOnboardingEvent, AuthOnboardingState> {
  AuthOnboardingBloc()
      : super(const AuthOnboardingState(auth: AuthOnboardingModel())) {
    on<AuthEmailChanged>(_onEmailChanged);
    on<AuthPasswordChanged>(_onPasswordChanged);
    on<AuthContinuedAsGuest>(_onContinuedAsGuest);
  }

  void _onEmailChanged(
    AuthEmailChanged event,
    Emitter<AuthOnboardingState> emit,
  ) {
    emit(state.copyWith(auth: state.auth.copyWith(email: event.email)));
  }

  void _onPasswordChanged(
    AuthPasswordChanged event,
    Emitter<AuthOnboardingState> emit,
  ) {
    emit(state.copyWith(auth: state.auth.copyWith(password: event.password)));
  }

  void _onContinuedAsGuest(
    AuthContinuedAsGuest event,
    Emitter<AuthOnboardingState> emit,
  ) {
    emit(state.copyWith(auth: state.auth.copyWith(isGuest: true)));
  }
}
