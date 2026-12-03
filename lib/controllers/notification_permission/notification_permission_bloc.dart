import 'package:flutter_bloc/flutter_bloc.dart';

import '../../models/notification_permission_model.dart';
import 'notification_permission_event.dart';
import 'notification_permission_state.dart';

/// Controller (BLoC) managing onboarding notification toggle preferences.
class NotificationPermissionBloc
    extends Bloc<NotificationPermissionEvent, NotificationPermissionState> {
  NotificationPermissionBloc()
      : super(
          const NotificationPermissionState(
            settings: NotificationPermissionModel(),
          ),
        ) {
    on<AdhanNotificationToggled>(_onAdhanToggled);
    on<DailyQuranReminderToggled>(_onDailyQuranToggled);
    on<EveningStoryToggled>(_onEveningStoryToggled);
  }

  void _onAdhanToggled(
    AdhanNotificationToggled event,
    Emitter<NotificationPermissionState> emit,
  ) {
    emit(
      state.copyWith(
        settings: state.settings.copyWith(adhanAtPrayerTime: event.enabled),
      ),
    );
  }

  void _onDailyQuranToggled(
    DailyQuranReminderToggled event,
    Emitter<NotificationPermissionState> emit,
  ) {
    emit(
      state.copyWith(
        settings: state.settings.copyWith(dailyQuranReminder: event.enabled),
      ),
    );
  }

  void _onEveningStoryToggled(
    EveningStoryToggled event,
    Emitter<NotificationPermissionState> emit,
  ) {
    emit(
      state.copyWith(
        settings: state.settings.copyWith(eveningStory: event.enabled),
      ),
    );
  }
}
