import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_theme.dart';
import '../auth_onboarding/sign_in_view.dart';
import '../auth_onboarding/widgets/auth_back_button.dart';
import '../auth_onboarding/widgets/auth_input_field.dart';
import 'widgets/account_menu_card.dart';

/// "Delete account / This is permanent" confirmation UI screen.
class DeleteAccountView extends StatefulWidget {
  const DeleteAccountView({super.key});

  @override
  State<DeleteAccountView> createState() => _DeleteAccountViewState();
}

class _DeleteAccountViewState extends State<DeleteAccountView> {
  String _confirmText = '';

  bool get _isConfirmed => _confirmText.trim() == 'DELETE';

  @override
  Widget build(BuildContext context) {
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
                                  'Delete account',
                                  style: TextStyle(
                                    fontFamily: 'serif',
                                    fontSize: 22,
                                    fontWeight: FontWeight.w700,
                                    color: AppTheme.textPrimary,
                                  ),
                                ),
                                SizedBox(height: 2),
                                Text(
                                  'This is permanent',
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
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: AppTheme.cardBorder),
                        ),
                        child: const Text(
                          'Your profile, notes, journal and logs will be deleted. Data is permanently removed after 30 days except records required by law.',
                          style: TextStyle(
                            fontSize: 14,
                            height: 1.45,
                            color: AppTheme.textPrimary,
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      AccountMenuCard(
                        title: 'Export my data first',
                        subtitle: 'Recommended',
                        onTap: () {},
                      ),
                      const SizedBox(height: 16),
                      AuthInputField(
                        label: 'Type DELETE to confirm',
                        hintText: '',
                        onChanged: (value) =>
                            setState(() => _confirmText = value),
                      ),
                      const Spacer(),
                      const SizedBox(height: 20),
                      SizedBox(
                        height: 54,
                        child: OutlinedButton(
                          onPressed: () {
                            if (!_isConfirmed) return;
                            Navigator.of(context).pushAndRemoveUntil(
                              MaterialPageRoute<void>(
                                builder: (_) => const SignInView(),
                              ),
                              (_) => false,
                            );
                          },
                          style: OutlinedButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: AppTheme.textPrimary,
                            side: const BorderSide(color: AppTheme.cardBorder),
                            shape: const StadiumBorder(),
                            textStyle: const TextStyle(
                              fontSize: 15.5,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          child: const Text('Delete my account'),
                        ),
                      ),
                      const SizedBox(height: 10),
                      SizedBox(
                        height: 54,
                        child: FilledButton(
                          onPressed: () => Navigator.of(context).maybePop(),
                          style: FilledButton.styleFrom(
                            backgroundColor: AppTheme.primaryGreen,
                            foregroundColor: Colors.white,
                            shape: const StadiumBorder(),
                            textStyle: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          child: const Text('Keep my account'),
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
