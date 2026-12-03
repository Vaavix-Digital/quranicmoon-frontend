import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quaranicmoon/controllers/notification_permission/notification_permission_bloc.dart';
import 'package:quaranicmoon/controllers/notification_permission/notification_permission_event.dart';
import 'package:quaranicmoon/controllers/notification_permission/notification_permission_state.dart';
import 'package:quaranicmoon/models/notification_permission_model.dart';

void main() {
  group('NotificationPermissionBloc', () {
    test('initial state has expected defaults', () {
      final bloc = NotificationPermissionBloc();
      expect(
        bloc.state.settings,
        const NotificationPermissionModel(
          adhanAtPrayerTime: true,
          dailyQuranReminder: true,
          eveningStory: false,
        ),
      );
      bloc.close();
    });

    blocTest<NotificationPermissionBloc, NotificationPermissionState>(
      'updates adhanAtPrayerTime when AdhanNotificationToggled is added',
      build: NotificationPermissionBloc.new,
      act: (bloc) => bloc.add(const AdhanNotificationToggled(false)),
      expect: () => const [
        NotificationPermissionState(
          settings: NotificationPermissionModel(
            adhanAtPrayerTime: false,
            dailyQuranReminder: true,
            eveningStory: false,
          ),
        ),
      ],
    );

    blocTest<NotificationPermissionBloc, NotificationPermissionState>(
      'updates eveningStory when EveningStoryToggled is added',
      build: NotificationPermissionBloc.new,
      act: (bloc) => bloc.add(const EveningStoryToggled(true)),
      expect: () => const [
        NotificationPermissionState(
          settings: NotificationPermissionModel(
            adhanAtPrayerTime: true,
            dailyQuranReminder: true,
            eveningStory: true,
          ),
        ),
      ],
    );
  });
}
