import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_theme.dart';
import 'password_updated_view.dart';
import 'widgets/auth_back_button.dart';
import 'widgets/auth_info_banner.dart';
import 'widgets/auth_input_field.dart';

/// "Choose a new password" UI screen.
class NewPasswordView extends StatelessWidget {
  const NewPasswordView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.creamBackground,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Align(
                alignment: Alignment.centerLeft,
                child: AuthBackButton(),
              ),
              const SizedBox(height: 18),
              const Text(
                'Choose a new password',
                style: TextStyle(
                  fontFamily: 'serif',
                  fontSize: 27,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.textPrimary,
                  letterSpacing: -0.2,
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'You will be signed out on other devices.',
                style: TextStyle(
                  fontSize: 14,
                  color: AppTheme.textSecondary,
                ),
              ),
              const SizedBox(height: 20),
              AuthInputField(
                label: 'New password',
                hintText: 'At least 8 characters',
                obscureText: true,
                onChanged: (_) {},
              ),
              const SizedBox(height: 14),
              AuthInputField(
                label: 'Confirm password',
                hintText: 'Repeat password',
                obscureText: true,
                onChanged: (_) {},
              ),
              const SizedBox(height: 16),
              const AuthInfoBanner(
                message: 'Use a password you do not use anywhere else.',
              ),
              const SizedBox(height: 18),
              SizedBox(
                height: 54,
                child: FilledButton(
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => const PasswordUpdatedView(),
                      ),
                    );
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
                  child: const Text('Save password'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
