import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quaranicmoon/controllers/onboarding_goals/onboarding_goals_bloc.dart';
import 'package:quaranicmoon/controllers/onboarding_goals/onboarding_goals_event.dart';
import 'package:quaranicmoon/controllers/onboarding_goals/onboarding_goals_state.dart';

void main() {
  group('OnboardingGoalsBloc', () {
    test('initial state has 6 goals and 3 selected by default', () {
      final bloc = OnboardingGoalsBloc();
      expect(bloc.state.goals.length, 6);
      expect(bloc.state.selectedIds, {'quran', 'pray', 'dhikr'});
      bloc.close();
    });

    blocTest<OnboardingGoalsBloc, OnboardingGoalsState>(
      'adds goalId when unselected goal is toggled',
      build: OnboardingGoalsBloc.new,
      act: (bloc) => bloc.add(const OnboardingGoalToggled('memorise')),
      expect: () => [
        isA<OnboardingGoalsState>().having(
          (s) => s.selectedIds,
          'selectedIds',
          {'quran', 'pray', 'dhikr', 'memorise'},
        ),
      ],
    );

    blocTest<OnboardingGoalsBloc, OnboardingGoalsState>(
      'removes goalId when selected goal is toggled',
      build: OnboardingGoalsBloc.new,
      act: (bloc) => bloc.add(const OnboardingGoalToggled('pray')),
      expect: () => [
        isA<OnboardingGoalsState>().having(
          (s) => s.selectedIds,
          'selectedIds',
          {'quran', 'dhikr'},
        ),
      ],
    );
  });
}
