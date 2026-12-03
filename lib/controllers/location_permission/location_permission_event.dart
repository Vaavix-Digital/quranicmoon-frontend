import 'package:equatable/equatable.dart';

/// Events handled by [LocationPermissionBloc].
sealed class LocationPermissionEvent extends Equatable {
  const LocationPermissionEvent();

  @override
  List<Object> get props => [];
}

/// User chose to allow device location.
final class AllowLocationRequested extends LocationPermissionEvent {
  const AllowLocationRequested();
}

/// User chose to enter their city manually instead.
final class EnterCityRequested extends LocationPermissionEvent {
  const EnterCityRequested();
}
