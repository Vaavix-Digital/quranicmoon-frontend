import 'package:equatable/equatable.dart';

/// Data model representing the onboarding account creation state.
class AuthOnboardingModel extends Equatable {
  const AuthOnboardingModel({
    this.email = '',
    this.password = '',
    this.isGuest = false,
  });

  final String email;
  final String password;
  final bool isGuest;

  AuthOnboardingModel copyWith({
    String? email,
    String? password,
    bool? isGuest,
  }) {
    return AuthOnboardingModel(
      email: email ?? this.email,
      password: password ?? this.password,
      isGuest: isGuest ?? this.isGuest,
    );
  }

  @override
  List<Object> get props => [email, password, isGuest];
}
