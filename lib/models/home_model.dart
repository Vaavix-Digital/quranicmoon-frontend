import 'package:equatable/equatable.dart';

/// Single prayer time entry displayed in the prayer summary card.
class PrayerTimeItem extends Equatable {
  const PrayerTimeItem({
    required this.name,
    required this.time,
    this.isNext = false,
  });

  final String name;
  final String time;
  final bool isNext;

  @override
  List<Object> get props => [name, time, isNext];
}

/// Data model representing the Home screen state.
class HomeModel extends Equatable {
  const HomeModel({
    this.selectedTabIndex = 0,
    this.streakCount = 12,
    this.cityName = 'Bristol, UK',
    this.nextPrayerName = 'Asr',
    this.nextPrayerTime = '14:10',
    this.nextPrayerCountdown = 'in 1h 24m',
    this.prayerTimes = const [],
    this.isAyahPlaying = false,
    this.isAyahBookmarked = false,
  });

  final int selectedTabIndex;
  final int streakCount;
  final String cityName;
  final String nextPrayerName;
  final String nextPrayerTime;
  final String nextPrayerCountdown;
  final List<PrayerTimeItem> prayerTimes;
  final bool isAyahPlaying;
  final bool isAyahBookmarked;

  HomeModel copyWith({
    int? selectedTabIndex,
    int? streakCount,
    bool? isAyahPlaying,
    bool? isAyahBookmarked,
  }) {
    return HomeModel(
      selectedTabIndex: selectedTabIndex ?? this.selectedTabIndex,
      streakCount: streakCount ?? this.streakCount,
      cityName: cityName,
      nextPrayerName: nextPrayerName,
      nextPrayerTime: nextPrayerTime,
      nextPrayerCountdown: nextPrayerCountdown,
      prayerTimes: prayerTimes,
      isAyahPlaying: isAyahPlaying ?? this.isAyahPlaying,
      isAyahBookmarked: isAyahBookmarked ?? this.isAyahBookmarked,
    );
  }

  @override
  List<Object> get props => [
        selectedTabIndex,
        streakCount,
        cityName,
        nextPrayerName,
        nextPrayerTime,
        nextPrayerCountdown,
        prayerTimes,
        isAyahPlaying,
        isAyahBookmarked,
      ];
}
