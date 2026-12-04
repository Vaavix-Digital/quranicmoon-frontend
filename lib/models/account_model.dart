import 'package:equatable/equatable.dart';

/// Data model representing the user's account profile details.
class AccountModel extends Equatable {
  const AccountModel({
    this.name = 'Amina',
    this.username = 'amina',
    this.about = '',
    this.email = 'you@example.com',
    this.planLabel = 'Premium',
  });

  final String name;
  final String username;
  final String about;
  final String email;
  final String planLabel;

  AccountModel copyWith({
    String? name,
    String? username,
    String? about,
    String? email,
    String? planLabel,
  }) {
    return AccountModel(
      name: name ?? this.name,
      username: username ?? this.username,
      about: about ?? this.about,
      email: email ?? this.email,
      planLabel: planLabel ?? this.planLabel,
    );
  }

  @override
  List<Object> get props => [name, username, about, email, planLabel];
}
