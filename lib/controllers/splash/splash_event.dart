import 'package:equatable/equatable.dart';

/// Events handled by [SplashBloc].
sealed class SplashEvent extends Equatable {
  const SplashEvent();

  @override
  List<Object> get props => [];
}

/// Triggers splash initialization and minimum display delay.
final class SplashStarted extends SplashEvent {
  const SplashStarted();
}
