import 'package:flutter_bloc/flutter_bloc.dart';

import '../../models/ad_choices_model.dart';
import 'ad_choices_event.dart';
import 'ad_choices_state.dart';

/// Controller (BLoC) managing ad consent choices.
class AdChoicesBloc extends Bloc<AdChoicesEvent, AdChoicesState> {
  AdChoicesBloc() : super(const AdChoicesState(adChoices: AdChoicesModel())) {
    on<AdConsentAccepted>(_onAccepted);
    on<AdConsentRejected>(_onRejected);
    on<AdConsentManageRequested>(_onManageRequested);
  }

  void _onAccepted(AdConsentAccepted event, Emitter<AdChoicesState> emit) {
    emit(
      state.copyWith(
        adChoices: state.adChoices.copyWith(choice: AdConsentChoice.accepted),
      ),
    );
  }

  void _onRejected(AdConsentRejected event, Emitter<AdChoicesState> emit) {
    emit(
      state.copyWith(
        adChoices: state.adChoices.copyWith(choice: AdConsentChoice.rejected),
      ),
    );
  }

  void _onManageRequested(
    AdConsentManageRequested event,
    Emitter<AdChoicesState> emit,
  ) {
    emit(
      state.copyWith(
        adChoices: state.adChoices.copyWith(choice: AdConsentChoice.managing),
      ),
    );
  }
}
