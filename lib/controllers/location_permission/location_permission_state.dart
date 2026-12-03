import 'package:equatable/equatable.dart';

import '../../models/location_permission_model.dart';

/// State emitted by [LocationPermissionBloc].
final class LocationPermissionState extends Equatable {
  const LocationPermissionState({required this.location});

  final LocationPermissionModel location;

  LocationPermissionState copyWith({LocationPermissionModel? location}) {
    return LocationPermissionState(location: location ?? this.location);
  }

  @override
  List<Object> get props => [location];
}
