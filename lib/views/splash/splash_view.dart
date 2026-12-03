import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../controllers/splash/splash_bloc.dart';
import '../../controllers/splash/splash_state.dart';
import '../../core/constants/app_constants.dart';
import '../../core/theme/app_theme.dart';
import '../../models/splash_model.dart';
import '../language/language_selection_view.dart';
import 'widgets/concentric_rings_painter.dart';
import 'widgets/splash_logo.dart';

/// Splash screen view displaying the Quaranicmoon brand and loading state.
class SplashView extends StatelessWidget {
  const SplashView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<SplashBloc, SplashState>(
      listenWhen: (previous, current) =>
          previous.splash.status != current.splash.status &&
          current.splash.status == SplashStatus.ready,
      listener: (context, state) {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute<void>(
            builder: (_) => const LanguageSelectionView(),
          ),
        );
      },
      child: Scaffold(
        backgroundColor: AppTheme.primaryGreen,
        body: Stack(
          fit: StackFit.expand,
          children: [
            const CustomPaint(painter: ConcentricRingsPainter()),
            SafeArea(
              child: Column(
                children: [
                  const Spacer(flex: 5),
                  const SplashLogo(),
                  const SizedBox(height: 24),
                  const Text(
                    AppConstants.appTitle,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontFamily: 'serif',
                      fontSize: 32,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                      letterSpacing: 0.3,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    AppConstants.appTagline,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      color: Colors.white.withValues(alpha: 0.85),
                    ),
                  ),
                  const Spacer(flex: 5),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 36),
                    child: BlocBuilder<SplashBloc, SplashState>(
                      builder: (context, state) {
                        return Text(
                          state.splash.statusMessage,
                          style: TextStyle(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w400,
                            color: Colors.white.withValues(alpha: 0.78),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
