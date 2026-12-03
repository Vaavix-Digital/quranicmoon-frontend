import 'package:equatable/equatable.dart';

/// Selected location setup mode during onboarding.
enum LocationMode { none, deviceLocation, manualCity }

/// Data model representing the location permission onboarding state.
class LocationPermissionModel extends Equatable {
  const LocationPermissionModel({
    this.mode = LocationMode.none,
  });

  final LocationMode mode;

  LocationPermissionModel copyWith({LocationMode? mode}) {
    return LocationPermissionModel(mode: mode ?? this.mode);
  }

  @override
  List<Object> get props => [mode];
}
