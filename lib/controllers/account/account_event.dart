import 'package:equatable/equatable.dart';

/// Events handled by [AccountBloc].
sealed class AccountEvent extends Equatable {
  const AccountEvent();

  @override
  List<Object> get props => [];
}

/// Updates the displayed account profile details.
final class AccountProfileUpdated extends AccountEvent {
  const AccountProfileUpdated({
    this.name,
    this.username,
    this.about,
    this.email,
  });

  final String? name;
  final String? username;
  final String? about;
  final String? email;

  @override
  List<Object> get props => [
        name ?? '',
        username ?? '',
        about ?? '',
        email ?? '',
      ];
}
