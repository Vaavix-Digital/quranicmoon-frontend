import 'package:flutter_bloc/flutter_bloc.dart';

import '../../models/location_permission_model.dart';
import 'location_permission_event.dart';
import 'location_permission_state.dart';

/// Controller (BLoC) managing onboarding location permission selection.
class LocationPermissionBloc
    extends Bloc<LocationPermissionEvent, LocationPermissionState> {
  LocationPermissionBloc()
      : super(
          const LocationPermissionState(
            location: LocationPermissionModel(),
          ),
        ) {
    on<AllowLocationRequested>(_onAllowLocation);
    on<EnterCityRequested>(_onEnterCity);
  }

  void _onAllowLocation(
    AllowLocationRequested event,
    Emitter<LocationPermissionState> emit,
  ) {
    emit(
      state.copyWith(
        location: state.location.copyWith(mode: LocationMode.deviceLocation),
      ),
    );
  }

  void _onEnterCity(
    EnterCityRequested event,
    Emitter<LocationPermissionState> emit,
  ) {
    emit(
      state.copyWith(
        location: state.location.copyWith(mode: LocationMode.manualCity),
      ),
    );
  }
}
