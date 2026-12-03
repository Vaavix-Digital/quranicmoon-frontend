import 'package:equatable/equatable.dart';

/// Data model representing onboarding notification preferences.
class NotificationPermissionModel extends Equatable {
  const NotificationPermissionModel({
    this.adhanAtPrayerTime = true,
    this.dailyQuranReminder = true,
    this.eveningStory = false,
  });

  final bool adhanAtPrayerTime;
  final bool dailyQuranReminder;
  final bool eveningStory;

  NotificationPermissionModel copyWith({
    bool? adhanAtPrayerTime,
    bool? dailyQuranReminder,
    bool? eveningStory,
  }) {
    return NotificationPermissionModel(
      adhanAtPrayerTime: adhanAtPrayerTime ?? this.adhanAtPrayerTime,
      dailyQuranReminder: dailyQuranReminder ?? this.dailyQuranReminder,
      eveningStory: eveningStory ?? this.eveningStory,
    );
  }

  @override
  List<Object> get props => [
        adhanAtPrayerTime,
        dailyQuranReminder,
        eveningStory,
      ];
}
