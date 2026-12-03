import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quaranicmoon/controllers/location_permission/location_permission_bloc.dart';
import 'package:quaranicmoon/controllers/location_permission/location_permission_event.dart';
import 'package:quaranicmoon/controllers/location_permission/location_permission_state.dart';
import 'package:quaranicmoon/models/location_permission_model.dart';

void main() {
  group('LocationPermissionBloc', () {
    test('initial state has LocationMode.none', () {
      final bloc = LocationPermissionBloc();
      expect(bloc.state.location.mode, LocationMode.none);
      bloc.close();
    });

    blocTest<LocationPermissionBloc, LocationPermissionState>(
      'emits deviceLocation when AllowLocationRequested is added',
      build: LocationPermissionBloc.new,
      act: (bloc) => bloc.add(const AllowLocationRequested()),
      expect: () => const [
        LocationPermissionState(
          location: LocationPermissionModel(mode: LocationMode.deviceLocation),
        ),
      ],
    );

    blocTest<LocationPermissionBloc, LocationPermissionState>(
      'emits manualCity when EnterCityRequested is added',
      build: LocationPermissionBloc.new,
      act: (bloc) => bloc.add(const EnterCityRequested()),
      expect: () => const [
        LocationPermissionState(
          location: LocationPermissionModel(mode: LocationMode.manualCity),
        ),
      ],
    );
  });
}
