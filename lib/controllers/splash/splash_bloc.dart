import 'package:flutter_bloc/flutter_bloc.dart';

import '../../models/splash_model.dart';
import 'splash_event.dart';
import 'splash_state.dart';

/// Controller (BLoC) managing splash initialization before navigating home.
class SplashBloc extends Bloc<SplashEvent, SplashState> {
  SplashBloc({this.delay = const Duration(seconds: 2)})
      : super(const SplashState(splash: SplashModel())) {
    on<SplashStarted>(_onStarted);
  }

  final Duration delay;

  Future<void> _onStarted(
    SplashStarted event,
    Emitter<SplashState> emit,
  ) async {
    emit(
      state.copyWith(
        splash: state.splash.copyWith(status: SplashStatus.loading),
      ),
    );
    await Future<void>.delayed(delay);
    emit(
      state.copyWith(
        splash: state.splash.copyWith(status: SplashStatus.ready),
      ),
    );
  }
}
