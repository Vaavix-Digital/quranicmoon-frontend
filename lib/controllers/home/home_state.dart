import 'package:equatable/equatable.dart';

import '../../models/home_model.dart';

/// State emitted by [HomeBloc], wrapping [HomeModel].
final class HomeState extends Equatable {
  const HomeState({required this.home});

  final HomeModel home;

  HomeState copyWith({HomeModel? home}) {
    return HomeState(home: home ?? this.home);
  }

  @override
  List<Object> get props => [home];
}
