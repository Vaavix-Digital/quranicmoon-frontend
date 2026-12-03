import 'package:flutter_bloc/flutter_bloc.dart';

import '../../models/privacy_promise_model.dart';
import 'privacy_promise_event.dart';
import 'privacy_promise_state.dart';

/// Controller (BLoC) managing privacy promise toggle preferences.
class PrivacyPromiseBloc
    extends Bloc<PrivacyPromiseEvent, PrivacyPromiseState> {
  PrivacyPromiseBloc()
      : super(const PrivacyPromiseState(preferences: PrivacyPromiseModel())) {
    on<HelpImproveAppToggled>(_onHelpImproveAppToggled);
    on<PersonalisedAdsToggled>(_onPersonalisedAdsToggled);
  }

  void _onHelpImproveAppToggled(
    HelpImproveAppToggled event,
    Emitter<PrivacyPromiseState> emit,
  ) {
    emit(
      state.copyWith(
        preferences: state.preferences.copyWith(helpImproveApp: event.enabled),
      ),
    );
  }

  void _onPersonalisedAdsToggled(
    PersonalisedAdsToggled event,
    Emitter<PrivacyPromiseState> emit,
  ) {
    emit(
      state.copyWith(
        preferences: state.preferences.copyWith(personalisedAds: event.enabled),
      ),
    );
  }
}
