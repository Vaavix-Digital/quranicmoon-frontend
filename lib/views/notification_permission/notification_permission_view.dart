import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../controllers/notification_permission/notification_permission_bloc.dart';
import '../../controllers/notification_permission/notification_permission_event.dart';
import '../../controllers/notification_permission/notification_permission_state.dart';
import '../../core/theme/app_theme.dart';
import '../auth_onboarding/save_progress_view.dart';
import 'widgets/notification_preview_card.dart';

/// Onboarding notification permission UI screen.
class NotificationPermissionView extends StatelessWidget {
  const NotificationPermissionView({super.key});

  void _navigateNext(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => const SaveProgressView()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.creamBackground,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: List.generate(5, (index) {
                  return Expanded(
                    child: Container(
                      height: 3.5,
                      margin: EdgeInsets.only(right: index < 4 ? 6 : 0),
                      decoration: BoxDecoration(
                        color: AppTheme.primaryGreen,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  );
                }),
              ),
              const SizedBox(height: 24),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const Text(
                        'Never miss a prayer',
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
                        'Allow notifications for the adhan and gentle reminders. You choose each one.',
                        style: TextStyle(
                          fontSize: 14,
                          height: 1.4,
                          color: AppTheme.textSecondary,
                        ),
                      ),
                      const SizedBox(height: 20),
                      const NotificationPreviewCard(),
                      const SizedBox(height: 16),
                      BlocBuilder<NotificationPermissionBloc,
                          NotificationPermissionState>(
                        builder: (context, state) {
                          final settings = state.settings;
                          return Container(
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(18),
                              border: Border.all(color: AppTheme.cardBorder),
                            ),
                            clipBehavior: Clip.antiAlias,
                            child: Column(
                              children: [
                                _NotificationToggleRow(
                                  title: 'Adhan at prayer time',
                                  value: settings.adhanAtPrayerTime,
                                  onChanged: (enabled) => context
                                      .read<NotificationPermissionBloc>()
                                      .add(AdhanNotificationToggled(enabled)),
                                ),
                                const Divider(
                                  height: 1,
                                  thickness: 1,
                                  color: AppTheme.dividerColor,
                                ),
                                _NotificationToggleRow(
                                  title: 'Daily Quran reading reminder',
                                  value: settings.dailyQuranReminder,
                                  onChanged: (enabled) => context
                                      .read<NotificationPermissionBloc>()
                                      .add(DailyQuranReminderToggled(enabled)),
                                ),
                                const Divider(
                                  height: 1,
                                  thickness: 1,
                                  color: AppTheme.dividerColor,
                                ),
                                _NotificationToggleRow(
                                  title: 'Evening story',
                                  value: settings.eveningStory,
                                  onChanged: (enabled) => context
                                      .read<NotificationPermissionBloc>()
                                      .add(EveningStoryToggled(enabled)),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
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
                  child: const Text('Allow notifications'),
                ),
              ),
              const SizedBox(height: 4),
              TextButton(
                onPressed: () => _navigateNext(context),
                style: TextButton.styleFrom(
                  foregroundColor: AppTheme.textSecondary,
                  textStyle: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                child: const Text('Not now'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NotificationToggleRow extends StatelessWidget {
  const _NotificationToggleRow({
    required this.title,
    required this.value,
    required this.onChanged,
  });

  final String title;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Row(
        children: [
          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 14.5,
                fontWeight: FontWeight.w500,
                color: AppTheme.textPrimary,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Switch(
            value: value,
            onChanged: onChanged,
            thumbColor: const WidgetStatePropertyAll(Colors.white),
            trackOutlineColor: const WidgetStatePropertyAll(Colors.transparent),
            trackColor: WidgetStateProperty.resolveWith((states) {
              return states.contains(WidgetState.selected)
                  ? AppTheme.primaryGreen
                  : const Color(0xFFD4D1C7);
            }),
          ),
        ],
      ),
    );
  }
}
