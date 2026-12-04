import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import 'controllers/account/account_bloc.dart';
import 'controllers/ad_choices/ad_choices_bloc.dart';
import 'controllers/age_gate/age_gate_bloc.dart';
import 'controllers/auth_onboarding/auth_onboarding_bloc.dart';
import 'controllers/home/home_bloc.dart';
import 'controllers/language/language_bloc.dart';
import 'controllers/location_permission/location_permission_bloc.dart';
import 'controllers/notification_permission/notification_permission_bloc.dart';
import 'controllers/onboarding_goals/onboarding_goals_bloc.dart';
import 'controllers/privacy_promise/privacy_promise_bloc.dart';
import 'controllers/quick_tour/quick_tour_bloc.dart';
import 'controllers/splash/splash_bloc.dart';
import 'controllers/splash/splash_event.dart';
import 'core/constants/app_constants.dart';
import 'core/theme/app_theme.dart';
import 'views/splash/splash_view.dart';

/// Root application widget wiring global BLoC providers and theme.
class App extends StatelessWidget {
  const App({
    super.key,
    this.splashDelay = const Duration(seconds: 2),
  });

  final Duration splashDelay;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) =>
              SplashBloc(delay: splashDelay)..add(const SplashStarted()),
        ),
        BlocProvider(create: (_) => LanguageBloc()),
        BlocProvider(create: (_) => AgeGateBloc()),
        BlocProvider(create: (_) => PrivacyPromiseBloc()),
        BlocProvider(create: (_) => AdChoicesBloc()),
        BlocProvider(create: (_) => OnboardingGoalsBloc()),
        BlocProvider(create: (_) => LocationPermissionBloc()),
        BlocProvider(create: (_) => NotificationPermissionBloc()),
        BlocProvider(create: (_) => AuthOnboardingBloc()),
        BlocProvider(create: (_) => QuickTourBloc()),
        BlocProvider(create: (_) => HomeBloc()),
        BlocProvider(create: (_) => AccountBloc()),
      ],
      child: MaterialApp(
        title: AppConstants.appTitle,
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        home: const SplashView(),
      ),
    );
  }
}
