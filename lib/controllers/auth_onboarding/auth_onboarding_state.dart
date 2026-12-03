import 'package:equatable/equatable.dart';

import '../../models/auth_onboarding_model.dart';

/// State emitted by [AuthOnboardingBloc].
final class AuthOnboardingState extends Equatable {
  const AuthOnboardingState({required this.auth});

  final AuthOnboardingModel auth;

  AuthOnboardingState copyWith({AuthOnboardingModel? auth}) {
    return AuthOnboardingState(auth: auth ?? this.auth);
  }

  @override
  List<Object> get props => [auth];
}
