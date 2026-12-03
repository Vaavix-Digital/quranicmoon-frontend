import 'package:equatable/equatable.dart';

import '../../models/notification_permission_model.dart';

/// State emitted by [NotificationPermissionBloc].
final class NotificationPermissionState extends Equatable {
  const NotificationPermissionState({required this.settings});

  final NotificationPermissionModel settings;

  NotificationPermissionState copyWith({
    NotificationPermissionModel? settings,
  }) {
    return NotificationPermissionState(settings: settings ?? this.settings);
  }

  @override
  List<Object> get props => [settings];
}
