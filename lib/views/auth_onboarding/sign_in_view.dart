import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../controllers/auth_onboarding/auth_onboarding_bloc.dart';
import '../../controllers/auth_onboarding/auth_onboarding_event.dart';
import '../../core/theme/app_theme.dart';
import '../home/home_view.dart';
import 'reset_password_view.dart';
import 'widgets/auth_input_field.dart';

/// Onboarding "Welcome back" sign-in UI screen.
class SignInView extends StatelessWidget {
  const SignInView({super.key});

  void _navigateHome(BuildContext context) {
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute<void>(builder: (_) => const HomeView()),
      (_) => false,
    );
  }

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
              Align(
                alignment: Alignment.centerLeft,
                child: Material(
                  color: Colors.white,
                  shape: const CircleBorder(
                    side: BorderSide(color: AppTheme.cardBorder),
                  ),
                  child: InkWell(
                    onTap: () => Navigator.of(context).maybePop(),
                    customBorder: const CircleBorder(),
                    child: const SizedBox(
                      width: 42,
                      height: 42,
                      child: Icon(
                        Icons.chevron_left,
                        color: AppTheme.textPrimary,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 18),
              const Text(
                'Welcome back',
                style: TextStyle(
                  fontFamily: 'serif',
                  fontSize: 28,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.textPrimary,
                  letterSpacing: -0.2,
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'Sign in to sync your progress across devices.',
                style: TextStyle(
                  fontSize: 14,
                  color: AppTheme.textSecondary,
                ),
              ),
              const SizedBox(height: 20),
              AuthInputField(
                label: 'Email',
                hintText: 'you@example.com',
                keyboardType: TextInputType.emailAddress,
                onChanged: (value) => context
                    .read<AuthOnboardingBloc>()
                    .add(AuthEmailChanged(value)),
              ),
              const SizedBox(height: 14),
              AuthInputField(
                label: 'Password',
                hintText: 'Your password',
                obscureText: true,
                onChanged: (value) => context
                    .read<AuthOnboardingBloc>()
                    .add(AuthPasswordChanged(value)),
              ),
              const SizedBox(height: 10),
              Center(
                child: TextButton(
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => const ResetPasswordView(),
                      ),
                    );
                  },
                  style: TextButton.styleFrom(
                    foregroundColor: AppTheme.primaryGreen,
                    textStyle: const TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  child: const Text('Forgot password?'),
                ),
              ),
              const SizedBox(height: 8),
              SizedBox(
                height: 54,
                child: FilledButton(
                  onPressed: () => _navigateHome(context),
                  style: FilledButton.styleFrom(
                    backgroundColor: AppTheme.primaryGreen,
                    foregroundColor: Colors.white,
                    shape: const StadiumBorder(),
                    textStyle: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  child: const Text('Sign in'),
                ),
              ),
              const SizedBox(height: 12),
              _OutlinedSsoButton(
                label: 'Continue with Apple',
                onPressed: () => _navigateHome(context),
              ),
              const SizedBox(height: 10),
              _OutlinedSsoButton(
                label: 'Continue with Google',
                onPressed: () => _navigateHome(context),
              ),
              const SizedBox(height: 20),
              Center(
                child: TextButton(
                  onPressed: () => Navigator.of(context).maybePop(),
                  style: TextButton.styleFrom(
                    foregroundColor: AppTheme.primaryGreen,
                    textStyle: const TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  child: const Text('New here? Create an account'),
                ),
              ),
              Center(
                child: TextButton(
                  onPressed: () {
                    context
                        .read<AuthOnboardingBloc>()
                        .add(const AuthContinuedAsGuest());
                    _navigateHome(context);
                  },
                  style: TextButton.styleFrom(
                    foregroundColor: AppTheme.textSecondary,
                    textStyle: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  child: const Text('Continue without an account'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _OutlinedSsoButton extends StatelessWidget {
  const _OutlinedSsoButton({
    required this.label,
    required this.onPressed,
  });

  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 52,
      child: OutlinedButton(
        onPressed: onPressed,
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
        child: Text(label),
      ),
    );
  }
}
