import 'package:flutter_bloc/flutter_bloc.dart';

import '../../models/account_model.dart';
import 'account_event.dart';
import 'account_state.dart';

/// Controller (BLoC) managing account screen state.
class AccountBloc extends Bloc<AccountEvent, AccountState> {
  AccountBloc() : super(const AccountState(account: AccountModel())) {
    on<AccountProfileUpdated>(_onProfileUpdated);
  }

  void _onProfileUpdated(
    AccountProfileUpdated event,
    Emitter<AccountState> emit,
  ) {
    emit(
      state.copyWith(
        account: state.account.copyWith(
          name: event.name,
          username: event.username,
          about: event.about,
          email: event.email,
        ),
      ),
    );
  }
}
