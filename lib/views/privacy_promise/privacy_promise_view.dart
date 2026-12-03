import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../controllers/privacy_promise/privacy_promise_bloc.dart';
import '../../controllers/privacy_promise/privacy_promise_event.dart';
import '../../controllers/privacy_promise/privacy_promise_state.dart';
import '../../core/theme/app_theme.dart';
import '../ad_choices/ad_choices_view.dart';
import 'widgets/privacy_toggle_tile.dart';

/// Onboarding privacy promise UI screen.
class PrivacyPromiseView extends StatelessWidget {
  const PrivacyPromiseView({super.key});

  static const List<String> _promises = [
    'We never sell your personal data',
    'Location stays on your phone for prayer times',
    'No ads on Quran pages or recitation',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.creamBackground,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 24, 20, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Our promise to you',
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
                'Your worship is private. Here is exactly how we treat your data.',
                style: TextStyle(
                  fontSize: 14,
                  height: 1.4,
                  color: AppTheme.textSecondary,
                ),
              ),
              const SizedBox(height: 20),
              Container(
                decoration: BoxDecoration(
                  color: AppTheme.primaryGreen,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Column(
                  children: [
                    for (var i = 0; i < _promises.length; i++) ...[
                      if (i > 0)
                        Divider(
                          height: 1,
                          thickness: 1,
                          color: Colors.white.withValues(alpha: 0.16),
                        ),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 14,
                        ),
                        child: Row(
                          children: [
                            const Icon(
                              Icons.check,
                              color: Colors.white,
                              size: 18,
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                _promises[i],
                                style: const TextStyle(
                                  fontSize: 14.5,
                                  height: 1.35,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: 16),
              BlocBuilder<PrivacyPromiseBloc, PrivacyPromiseState>(
                builder: (context, state) {
                  final prefs = state.preferences;
                  return Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: AppTheme.cardBorder),
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: Column(
                      children: [
                        PrivacyToggleTile(
                          title: 'Help improve the app',
                          subtitle: 'Anonymous usage statistics',
                          value: prefs.helpImproveApp,
                          onChanged: (enabled) => context
                              .read<PrivacyPromiseBloc>()
                              .add(HelpImproveAppToggled(enabled)),
                        ),
                        const Divider(
                          height: 1,
                          thickness: 1,
                          color: AppTheme.dividerColor,
                        ),
                        PrivacyToggleTile(
                          title: 'Personalised ads',
                          subtitle:
                              'Off means ads are not based on your activity',
                          value: prefs.personalisedAds,
                          onChanged: (enabled) => context
                              .read<PrivacyPromiseBloc>()
                              .add(PersonalisedAdsToggled(enabled)),
                        ),
                      ],
                    ),
                  );
                },
              ),
              const SizedBox(height: 16),
              const Text.rich(
                TextSpan(
                  style: TextStyle(
                    fontSize: 12.5,
                    height: 1.5,
                    color: AppTheme.textSecondary,
                  ),
                  children: [
                    TextSpan(
                      text:
                          'You can change these choices any time in Settings. Read the ',
                    ),
                    TextSpan(
                      text: 'privacy policy',
                      style: TextStyle(
                        color: AppTheme.primaryGreen,
                        fontWeight: FontWeight.w600,
                        decoration: TextDecoration.underline,
                        decorationColor: AppTheme.primaryGreen,
                      ),
                    ),
                    TextSpan(text: ' and '),
                    TextSpan(
                      text: 'terms',
                      style: TextStyle(
                        color: AppTheme.primaryGreen,
                        fontWeight: FontWeight.w600,
                        decoration: TextDecoration.underline,
                        decorationColor: AppTheme.primaryGreen,
                      ),
                    ),
                    TextSpan(text: '.'),
                  ],
                ),
              ),
              const Spacer(),
              SizedBox(
                height: 54,
                child: FilledButton(
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => const AdChoicesView(),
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
                  child: const Text('Agree and continue'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
