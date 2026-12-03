import 'package:equatable/equatable.dart';

/// Events handled by [HomeBloc].
sealed class HomeEvent extends Equatable {
  const HomeEvent();

  @override
  List<Object> get props => [];
}

/// Switches the active bottom navigation tab.
final class HomeTabSelected extends HomeEvent {
  const HomeTabSelected(this.index);

  final int index;

  @override
  List<Object> get props => [index];
}

/// Toggles playback of the Ayah of the day audio.
final class HomeAyahPlayToggled extends HomeEvent {
  const HomeAyahPlayToggled();
}

/// Toggles bookmark status of the Ayah of the day.
final class HomeAyahBookmarkToggled extends HomeEvent {
  const HomeAyahBookmarkToggled();
}
