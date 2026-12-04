import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quaranicmoon/controllers/account/account_bloc.dart';
import 'package:quaranicmoon/controllers/account/account_event.dart';
import 'package:quaranicmoon/controllers/account/account_state.dart';
import 'package:quaranicmoon/models/account_model.dart';

void main() {
  group('AccountBloc', () {
    test('initial state has default AccountModel', () {
      final bloc = AccountBloc();
      expect(bloc.state.account, const AccountModel());
      bloc.close();
    });

    blocTest<AccountBloc, AccountState>(
      'updates name and email when AccountProfileUpdated is added',
      build: AccountBloc.new,
      act: (bloc) => bloc.add(
        const AccountProfileUpdated(
          name: 'Yusuf',
          email: 'yusuf@example.com',
        ),
      ),
      expect: () => const [
        AccountState(
          account: AccountModel(
            name: 'Yusuf',
            email: 'yusuf@example.com',
          ),
        ),
      ],
    );
  });
}
