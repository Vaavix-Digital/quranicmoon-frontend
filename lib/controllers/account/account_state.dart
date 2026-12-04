import 'package:equatable/equatable.dart';

import '../../models/account_model.dart';

/// State emitted by [AccountBloc], wrapping [AccountModel].
final class AccountState extends Equatable {
  const AccountState({required this.account});

  final AccountModel account;

  AccountState copyWith({AccountModel? account}) {
    return AccountState(account: account ?? this.account);
  }

  @override
  List<Object> get props => [account];
}
