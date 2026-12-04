import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:quaranicmoon/app.dart';
import 'package:quaranicmoon/controllers/account/account_bloc.dart';
import 'package:quaranicmoon/controllers/auth_onboarding/auth_onboarding_bloc.dart';
import 'package:quaranicmoon/controllers/home/home_bloc.dart';
import 'package:quaranicmoon/core/constants/app_constants.dart';
import 'package:quaranicmoon/views/account/delete_account_view.dart';
import 'package:quaranicmoon/views/auth_onboarding/check_email_view.dart';
import 'package:quaranicmoon/views/auth_onboarding/reset_password_view.dart';
import 'package:quaranicmoon/views/auth_onboarding/session_expired_view.dart';
import 'package:quaranicmoon/views/auth_onboarding/sign_in_view.dart';
import 'package:quaranicmoon/views/auth_onboarding/signed_out_view.dart';
import 'package:quaranicmoon/views/home/home_view.dart';
import 'package:quaranicmoon/views/splash/widgets/splash_logo.dart';

void main() {
  testWidgets(
    'Full onboarding flow reaches HomeView',
    (WidgetTester tester) async {
      await tester.pumpWidget(
        const App(splashDelay: Duration(milliseconds: 100)),
      );

      expect(find.text(AppConstants.appTitle), findsOneWidget);
      expect(find.byType(SplashLogo), findsOneWidget);

      await tester.pump(const Duration(milliseconds: 150));
      await tester.pumpAndSettle();

      expect(find.text('Choose your language'), findsOneWidget);
      await tester.tap(find.text('Continue'));
      await tester.pumpAndSettle();

      expect(find.text('Your age'), findsOneWidget);
      await tester.tap(find.text('13 or older'));
      await tester.pump();
      await tester.tap(find.text('Continue'));
      await tester.pumpAndSettle();

      expect(find.text('Our promise to you'), findsOneWidget);
      await tester.tap(find.text('Agree and continue'));
      await tester.pumpAndSettle();

      expect(find.text('Ad choices'), findsOneWidget);
      await tester.tap(find.text('Accept'));
      await tester.pumpAndSettle();

      expect(find.text('What brings you here?'), findsOneWidget);
      await tester.tap(find.text('Continue'));
      await tester.pumpAndSettle();

      expect(find.text('Get accurate prayer\ntimes'), findsOneWidget);
      await tester.tap(find.text('Allow location'));
      await tester.pumpAndSettle();

      expect(find.text('Never miss a prayer'), findsOneWidget);
      expect(find.text('Asr time in Bristol'), findsOneWidget);
      expect(find.text('Adhan at prayer time'), findsOneWidget);
      expect(find.text('Allow notifications'), findsOneWidget);
      await tester.tap(find.text('Allow notifications'));
      await tester.pumpAndSettle();

      expect(find.text('Save your progress'), findsOneWidget);
      expect(find.text('Continue with Apple'), findsOneWidget);
      expect(find.text('Continue with Google'), findsOneWidget);
      expect(find.text('Create account'), findsOneWidget);
      await tester.ensureVisible(find.text('Continue as a guest'));
      await tester.tap(find.text('Continue as a guest'));
      await tester.pumpAndSettle();

      expect(find.text('Welcome'), findsOneWidget);
      expect(find.text('Account created'), findsOneWidget);
      expect(find.text("You're all set"), findsOneWidget);
      expect(find.text('How we use your data'), findsOneWidget);
      await tester.tap(find.text('Start'));
      await tester.pumpAndSettle();

      expect(find.text('Welcome back'), findsOneWidget);
      await tester.ensureVisible(find.text('Continue without an account'));
      await tester.tap(find.text('Continue without an account'));
      await tester.pumpAndSettle();

      expect(find.text('Assalamu alaikum'), findsOneWidget);
      expect(find.text('Next prayer'), findsOneWidget);
    },
  );

  testWidgets('SignInView renders expected fields and buttons', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      BlocProvider(
        create: (_) => AuthOnboardingBloc(),
        child: const MaterialApp(home: SignInView()),
      ),
    );

    expect(find.text('Welcome back'), findsOneWidget);
    expect(
      find.text('Sign in to sync your progress across devices.'),
      findsOneWidget,
    );
    expect(find.text('Forgot password?'), findsOneWidget);
    expect(find.text('Sign in'), findsOneWidget);
    expect(find.text('Continue with Apple'), findsOneWidget);
    expect(find.text('Continue with Google'), findsOneWidget);
    expect(find.text('New here? Create an account'), findsOneWidget);
    expect(find.text('Continue without an account'), findsOneWidget);
  });

  testWidgets('ResetPasswordView renders expected fields and info banner', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      BlocProvider(
        create: (_) => AuthOnboardingBloc(),
        child: const MaterialApp(home: ResetPasswordView()),
      ),
    );

    expect(find.text('Reset your password'), findsOneWidget);
    expect(find.text('Enter the email you used to sign up.'), findsOneWidget);
    expect(find.text('Send reset code'), findsOneWidget);
    expect(
      find.text(
        'We will email a 6-digit code. If you do not have an account with this email, no code is sent and nothing is revealed.',
      ),
      findsOneWidget,
    );
  });

  testWidgets('Password reset pages render expected UI', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      BlocProvider(
        create: (_) => AuthOnboardingBloc(),
        child: const MaterialApp(home: CheckEmailView()),
      ),
    );
    expect(find.text('Check your email'), findsOneWidget);
    expect(find.text('Verify'), findsOneWidget);
    expect(find.text('Send a new code'), findsOneWidget);

    await tester.tap(find.text('Verify'));
    await tester.pumpAndSettle();
    expect(find.text('Choose a new password'), findsOneWidget);
    expect(find.text('Save password'), findsOneWidget);

    await tester.tap(find.text('Save password'));
    await tester.pumpAndSettle();
    expect(find.text('All done'), findsOneWidget);
    expect(find.text('Password updated'), findsOneWidget);
    expect(find.text('Sign in'), findsOneWidget);
  });

  testWidgets('SessionExpiredView and SignedOutView render expected UI', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      BlocProvider(
        create: (_) => AuthOnboardingBloc(),
        child: const MaterialApp(home: SessionExpiredView()),
      ),
    );
    expect(find.text('Please sign in again'), findsOneWidget);
    expect(find.text('Continue as a guest'), findsOneWidget);

    await tester.pumpWidget(
      BlocProvider(
        create: (_) => AuthOnboardingBloc(),
        child: const MaterialApp(home: SignedOutView()),
      ),
    );
    expect(find.text('Signed out'), findsOneWidget);
    expect(find.text('For your security'), findsOneWidget);
    expect(find.text('Continue without account'), findsOneWidget);
  });

  testWidgets('HomeView renders prayer card, ayah, shortcuts, and nav bar', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MultiBlocProvider(
        providers: [
          BlocProvider(create: (_) => HomeBloc()),
          BlocProvider(create: (_) => AccountBloc()),
        ],
        child: const MaterialApp(home: HomeView()),
      ),
    );

    expect(find.text('Assalamu alaikum'), findsOneWidget);
    expect(find.text('Next prayer'), findsOneWidget);
    expect(find.text('Ayah of the day · 94:5'), findsOneWidget);
    expect(find.text('Qibla'), findsOneWidget);
    expect(find.text('Continue reading'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Quran'), findsOneWidget);
    expect(find.text('Prayer'), findsOneWidget);
    expect(find.text('Discover'), findsOneWidget);
    expect(find.text('Me'), findsOneWidget);

    await tester.tap(find.text('Me'));
    await tester.pumpAndSettle();

    expect(find.text('Account'), findsOneWidget);
    expect(find.text('Edit profile'), findsOneWidget);
    expect(find.text('Sign-in methods'), findsOneWidget);
    expect(find.text('Delete account'), findsOneWidget);

    await tester.tap(find.text('Edit profile'));
    await tester.pumpAndSettle();

    expect(find.text('How others see you'), findsOneWidget);
    expect(find.text('Change photo'), findsOneWidget);
    expect(find.text('Display name'), findsOneWidget);
    expect(find.text('Username'), findsOneWidget);
    expect(find.text('About you (optional)'), findsOneWidget);
    expect(find.text('Save'), findsOneWidget);
  });

  testWidgets('DeleteAccountView renders warning, checklist, and buttons', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(home: DeleteAccountView()),
    );

    expect(find.text('Delete account'), findsOneWidget);
    expect(find.text('This is permanent'), findsOneWidget);
    expect(find.text('Export my data first'), findsOneWidget);
    expect(find.text('Recommended'), findsOneWidget);
    expect(find.text('Type DELETE to confirm'), findsOneWidget);
    expect(find.text('Delete my account'), findsOneWidget);
    expect(find.text('Keep my account'), findsOneWidget);
  });
}
