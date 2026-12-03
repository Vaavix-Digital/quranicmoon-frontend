import 'package:flutter_bloc/flutter_bloc.dart';

import '../../models/home_model.dart';
import 'home_event.dart';
import 'home_state.dart';

/// Controller (BLoC) managing the Home dashboard UI state.
class HomeBloc extends Bloc<HomeEvent, HomeState> {
  HomeBloc()
      : super(
          const HomeState(
            home: HomeModel(
              prayerTimes: _defaultPrayerTimes,
            ),
          ),
        ) {
    on<HomeTabSelected>(_onTabSelected);
    on<HomeAyahPlayToggled>(_onAyahPlayToggled);
    on<HomeAyahBookmarkToggled>(_onAyahBookmarkToggled);
  }

  static const List<PrayerTimeItem> _defaultPrayerTimes = [
    PrayerTimeItem(name: 'Fajr', time: '05:55'),
    PrayerTimeItem(name: 'Dhuhr', time: '11:55'),
    PrayerTimeItem(name: 'Asr', time: '14:10', isNext: true),
    PrayerTimeItem(name: 'Maghrib', time: '16:20'),
    PrayerTimeItem(name: 'Isha', time: '17:55'),
  ];

  void _onTabSelected(HomeTabSelected event, Emitter<HomeState> emit) {
    emit(
      state.copyWith(
        home: state.home.copyWith(selectedTabIndex: event.index),
      ),
    );
  }

  void _onAyahPlayToggled(
    HomeAyahPlayToggled event,
    Emitter<HomeState> emit,
  ) {
    emit(
      state.copyWith(
        home: state.home.copyWith(isAyahPlaying: !state.home.isAyahPlaying),
      ),
    );
  }

  void _onAyahBookmarkToggled(
    HomeAyahBookmarkToggled event,
    Emitter<HomeState> emit,
  ) {
    emit(
      state.copyWith(
        home: state.home.copyWith(
          isAyahBookmarked: !state.home.isAyahBookmarked,
        ),
      ),
    );
  }
}
