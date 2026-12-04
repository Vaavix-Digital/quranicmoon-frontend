import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../controllers/account/account_bloc.dart';
import '../../controllers/account/account_state.dart';
import '../../core/theme/app_theme.dart';
import '../auth_onboarding/widgets/auth_back_button.dart';
import 'delete_account_view.dart';
import 'edit_profile_view.dart';
import 'widgets/account_menu_card.dart';

/// Account profile and settings UI screen.
class AccountView extends StatelessWidget {
  const AccountView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.creamBackground,
      body: SafeArea(
        child: BlocBuilder<AccountBloc, AccountState>(
          builder: (context, state) {
            final account = state.account;
            return SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      const AuthBackButton(),
                      Expanded(
                        child: Column(
                          children: [
                            const Text(
                              'Account',
                              style: TextStyle(
                                fontFamily: 'serif',
                                fontSize: 22,
                                fontWeight: FontWeight.w700,
                                color: AppTheme.textPrimary,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              account.name,
                              style: const TextStyle(
                                fontSize: 13,
                                color: AppTheme.textSecondary,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 42),
                    ],
                  ),
                  const SizedBox(height: 20),
                  AccountMenuCard(
                    title: account.name,
                    subtitle: '${account.email} · ${account.planLabel}',
                    showChevron: false,
                  ),
                  const SizedBox(height: 10),
                  AccountMenuCard(
                    title: 'Edit profile',
                    subtitle: 'Name and photo',
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => const EditProfileView(),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 10),
                  AccountMenuCard(
                    title: 'Email',
                    subtitle: account.email,
                    onTap: () {},
                  ),
                  const SizedBox(height: 10),
                  AccountMenuCard(
                    title: 'Password',
                    subtitle: 'Change',
                    onTap: () {},
                  ),
                  const SizedBox(height: 10),
                  AccountMenuCard(
                    title: 'Sign-in methods',
                    subtitle: 'Apple, Google',
                    onTap: () {},
                  ),
                  const SizedBox(height: 10),
                  AccountMenuCard(
                    title: 'Devices',
                    subtitle: 'Where you are signed in',
                    onTap: () {},
                  ),
                  const SizedBox(height: 10),
                  AccountMenuCard(
                    title: 'Delete account',
                    subtitle: 'Remove all your data',
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => const DeleteAccountView(),
                        ),
                      );
                    },
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
