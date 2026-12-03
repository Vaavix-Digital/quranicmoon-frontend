import 'package:equatable/equatable.dart';

/// Events handled by [AuthOnboardingBloc].
sealed class AuthOnboardingEvent extends Equatable {
  const AuthOnboardingEvent();

  @override
  List<Object> get props => [];
}

/// Updates the email input value.
final class AuthEmailChanged extends AuthOnboardingEvent {
  const AuthEmailChanged(this.email);

  final String email;

  @override
  List<Object> get props => [email];
}

/// Updates the password input value.
final class AuthPasswordChanged extends AuthOnboardingEvent {
  const AuthPasswordChanged(this.password);

  final String password;

  @override
  List<Object> get props => [password];
}

/// Marks onboarding account step as continued as guest.
final class AuthContinuedAsGuest extends AuthOnboardingEvent {
  const AuthContinuedAsGuest();
}
