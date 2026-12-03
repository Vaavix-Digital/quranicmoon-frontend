import 'package:equatable/equatable.dart';

import '../../models/splash_model.dart';

/// State emitted by [SplashBloc], wrapping [SplashModel].
final class SplashState extends Equatable {
  const SplashState({required this.splash});

  final SplashModel splash;

  SplashState copyWith({SplashModel? splash}) {
    return SplashState(splash: splash ?? this.splash);
  }

  @override
  List<Object> get props => [splash];
}
