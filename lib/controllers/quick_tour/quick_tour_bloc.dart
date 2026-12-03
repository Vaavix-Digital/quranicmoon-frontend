import 'package:flutter_bloc/flutter_bloc.dart';

import '../../models/quick_tour_model.dart';
import 'quick_tour_event.dart';
import 'quick_tour_state.dart';

/// Controller (BLoC) managing the onboarding quick tour.
class QuickTourBloc extends Bloc<QuickTourEvent, QuickTourState> {
  QuickTourBloc()
      : super(
          const QuickTourState(
            tour: QuickTourModel(tips: _defaultTips),
          ),
        ) {
    on<QuickTourCompleted>(_onCompleted);
  }

  static const List<String> _defaultTips = [
    'Tap the date to see prayer times',
    'Tap an ayah to save, share or study it',
    'Your streak lives on your profile',
  ];

  void _onCompleted(
    QuickTourCompleted event,
    Emitter<QuickTourState> emit,
  ) {
    emit(state.copyWith(tour: state.tour.copyWith(isCompleted: true)));
  }
}
