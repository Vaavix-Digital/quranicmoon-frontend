import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../controllers/account/account_bloc.dart';
import '../../controllers/account/account_event.dart';
import '../../core/theme/app_theme.dart';
import '../auth_onboarding/widgets/auth_back_button.dart';
import '../auth_onboarding/widgets/auth_info_banner.dart';
import '../auth_onboarding/widgets/auth_input_field.dart';

/// "Edit profile / How others see you" UI screen.
class EditProfileView extends StatefulWidget {
  const EditProfileView({super.key});

  @override
  State<EditProfileView> createState() => _EditProfileViewState();
}

class _EditProfileViewState extends State<EditProfileView> {
  late String _displayName;
  late String _username;
  late String _about;

  @override
  void initState() {
    super.initState();
    final account = context.read<AccountBloc>().state.account;
    _displayName = account.name;
    _username = account.username;
    _about = account.about;
  }

  @override
  Widget build(BuildContext context) {
    final initial =
        _displayName.trim().isNotEmpty ? _displayName.trim()[0].toUpperCase() : 'A';
    return Scaffold(
      backgroundColor: AppTheme.creamBackground,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: constraints.maxHeight - 36,
                ),
                child: IntrinsicHeight(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const Row(
                        children: [
                          AuthBackButton(),
                          Expanded(
                            child: Column(
                              children: [
                                Text(
                                  'Edit profile',
                                  style: TextStyle(
                                    fontFamily: 'serif',
                                    fontSize: 22,
                                    fontWeight: FontWeight.w700,
                                    color: AppTheme.textPrimary,
                                  ),
                                ),
                                SizedBox(height: 2),
                                Text(
                                  'How others see you',
                                  style: TextStyle(
                                    fontSize: 13,
                                    color: AppTheme.textSecondary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(width: 42),
                        ],
                      ),
                      const SizedBox(height: 20),
                      Container(
                        height: 112,
                        decoration: BoxDecoration(
                          color: AppTheme.selectedTileTint,
                          borderRadius: BorderRadius.circular(18),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          initial,
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF4F695E),
                          ),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Center(
                        child: TextButton(
                          onPressed: () {},
                          style: TextButton.styleFrom(
                            foregroundColor: AppTheme.primaryGreen,
                            textStyle: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          child: const Text('Change photo'),
                        ),
                      ),
                      const SizedBox(height: 8),
                      AuthInputField(
                        label: 'Display name',
                        hintText: _displayName,
                        onChanged: (value) {
                          if (value.trim().isNotEmpty) {
                            setState(() => _displayName = value.trim());
                          }
                        },
                      ),
                      const SizedBox(height: 14),
                      AuthInputField(
                        label: 'Username',
                        hintText: _username,
                        onChanged: (value) {
                          if (value.trim().isNotEmpty) {
                            _username = value.trim();
                          }
                        },
                      ),
                      const SizedBox(height: 14),
                      AuthInputField(
                        label: 'About you (optional)',
                        hintText: 'Short text',
                        onChanged: (value) => _about = value.trim(),
                      ),
                      const SizedBox(height: 16),
                      const AuthInfoBanner(
                        message:
                            'Your real name is never required. Others see only what you choose here.',
                      ),
                      const Spacer(),
                      const SizedBox(height: 20),
                      SizedBox(
                        height: 54,
                        child: FilledButton(
                          onPressed: () {
                            context.read<AccountBloc>().add(
                                  AccountProfileUpdated(
                                    name: _displayName,
                                    username: _username,
                                    about: _about,
                                  ),
                                );
                            Navigator.of(context).maybePop();
                          },
                          style: FilledButton.styleFrom(
                            backgroundColor: AppTheme.primaryGreen,
                            foregroundColor: Colors.white,
                            shape: const StadiumBorder(),
                            textStyle: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          child: const Text('Save'),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
