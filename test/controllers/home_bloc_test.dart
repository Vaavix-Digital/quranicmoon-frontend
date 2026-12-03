import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quaranicmoon/controllers/home/home_bloc.dart';
import 'package:quaranicmoon/controllers/home/home_event.dart';
import 'package:quaranicmoon/controllers/home/home_state.dart';

void main() {
  group('HomeBloc', () {
    test('initial state has 5 prayer times and selectedTabIndex 0', () {
      final bloc = HomeBloc();
      expect(bloc.state.home.selectedTabIndex, 0);
      expect(bloc.state.home.prayerTimes.length, 5);
      bloc.close();
    });

    blocTest<HomeBloc, HomeState>(
      'updates selectedTabIndex when HomeTabSelected is added',
      build: HomeBloc.new,
      act: (bloc) => bloc.add(const HomeTabSelected(2)),
      expect: () => [
        isA<HomeState>()
            .having((s) => s.home.selectedTabIndex, 'selectedTabIndex', 2),
      ],
    );

    blocTest<HomeBloc, HomeState>(
      'toggles isAyahPlaying when HomeAyahPlayToggled is added',
      build: HomeBloc.new,
      act: (bloc) => bloc.add(const HomeAyahPlayToggled()),
      expect: () => [
        isA<HomeState>()
            .having((s) => s.home.isAyahPlaying, 'isAyahPlaying', isTrue),
      ],
    );

    blocTest<HomeBloc, HomeState>(
      'toggles isAyahBookmarked when HomeAyahBookmarkToggled is added',
      build: HomeBloc.new,
      act: (bloc) => bloc.add(const HomeAyahBookmarkToggled()),
      expect: () => [
        isA<HomeState>()
            .having((s) => s.home.isAyahBookmarked, 'isAyahBookmarked', isTrue),
      ],
    );
  });
}
