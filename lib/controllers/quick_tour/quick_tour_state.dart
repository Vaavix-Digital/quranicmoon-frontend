import 'package:equatable/equatable.dart';

import '../../models/quick_tour_model.dart';

/// State emitted by [QuickTourBloc], wrapping [QuickTourModel].
final class QuickTourState extends Equatable {
  const QuickTourState({required this.tour});

  final QuickTourModel tour;

  QuickTourState copyWith({QuickTourModel? tour}) {
    return QuickTourState(tour: tour ?? this.tour);
  }

  @override
  List<Object> get props => [tour];
}
