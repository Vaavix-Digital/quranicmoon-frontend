import 'package:equatable/equatable.dart';

/// Events handled by [NotificationPermissionBloc].
sealed class NotificationPermissionEvent extends Equatable {
  const NotificationPermissionEvent();

  @override
  List<Object> get props => [];
}

/// Toggles Adhan at prayer time notifications.
final class AdhanNotificationToggled extends NotificationPermissionEvent {
  const AdhanNotificationToggled(this.enabled);

  final bool enabled;

  @override
  List<Object> get props => [enabled];
}

/// Toggles Daily Quran reading reminder notifications.
final class DailyQuranReminderToggled extends NotificationPermissionEvent {
  const DailyQuranReminderToggled(this.enabled);

  final bool enabled;

  @override
  List<Object> get props => [enabled];
}

/// Toggles Evening story notifications.
final class EveningStoryToggled extends NotificationPermissionEvent {
  const EveningStoryToggled(this.enabled);

  final bool enabled;

  @override
  List<Object> get props => [enabled];
}
