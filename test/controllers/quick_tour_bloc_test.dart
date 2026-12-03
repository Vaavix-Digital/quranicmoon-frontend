import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quaranicmoon/controllers/quick_tour/quick_tour_bloc.dart';
import 'package:quaranicmoon/controllers/quick_tour/quick_tour_event.dart';
import 'package:quaranicmoon/controllers/quick_tour/quick_tour_state.dart';

void main() {
  group('QuickTourBloc', () {
    test('initial state has 3 tips and isCompleted false', () {
      final bloc = QuickTourBloc();
      expect(bloc.state.tour.tips.length, 3);
      expect(bloc.state.tour.isCompleted, isFalse);
      bloc.close();
    });

    blocTest<QuickTourBloc, QuickTourState>(
      'emits isCompleted true when QuickTourCompleted is added',
      build: QuickTourBloc.new,
      act: (bloc) => bloc.add(const QuickTourCompleted()),
      expect: () => [
        isA<QuickTourState>().having(
          (s) => s.tour.isCompleted,
          'isCompleted',
          isTrue,
        ),
      ],
    );
  });
}
