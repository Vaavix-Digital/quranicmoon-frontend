import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quaranicmoon/views/location_permission/location_permission_view.dart';

import '../../controllers/quick_tour/quick_tour_bloc.dart';
import '../../controllers/quick_tour/quick_tour_event.dart';
import '../../controllers/quick_tour/quick_tour_state.dart';
import '../../core/theme/app_theme.dart';
import 'widgets/tour_tip_card.dart';

/// Onboarding Quick Tour UI screen.
class QuickTourView extends StatelessWidget {
  const QuickTourView({super.key});

  void _navigateNext(BuildContext context) {
    context.read<QuickTourBloc>().add(const QuickTourCompleted());
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute<void>(builder: (_) => const LocationPermissionView()),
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
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Material(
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
                  TextButton(
                    onPressed: () => _navigateNext(context),
                    style: TextButton.styleFrom(
                      foregroundColor: AppTheme.textSecondary,
                      textStyle: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    child: const Text('Skip'),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              const Text(
                'Quick tour',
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
                'Three things to know.',
                style: TextStyle(
                  fontSize: 14,
                  color: AppTheme.textSecondary,
                ),
              ),
              const SizedBox(height: 20),
              Container(
                height: 180,
                decoration: BoxDecoration(
                  color: AppTheme.selectedTileTint,
                  borderRadius: BorderRadius.circular(18),
                ),
                alignment: Alignment.center,
                child: const Text(
                  'Annotated tour of Home',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: Color(0xFF4F695E),
                  ),
                ),
              ),
              const SizedBox(height: 18),
              BlocBuilder<QuickTourBloc, QuickTourState>(
                builder: (context, state) {
                  final tips = state.tour.tips;
                  return Column(
                    children: [
                      for (var i = 0; i < tips.length; i++) ...[
                        if (i > 0) const SizedBox(height: 10),
                        TourTipCard(text: tips[i]),
                      ],
                    ],
                  );
                },
              ),
              const SizedBox(height: 20),
              SizedBox(
                height: 54,
                child: FilledButton(
                  onPressed: () => _navigateNext(context),
                  style: FilledButton.styleFrom(
                    backgroundColor: AppTheme.primaryGreen,
                    foregroundColor: Colors.white,
                    shape: const StadiumBorder(),
                    textStyle: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  child: const Text('Take me home'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
