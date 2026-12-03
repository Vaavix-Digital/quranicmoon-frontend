import 'package:equatable/equatable.dart';

/// Events handled by [AdChoicesBloc].
sealed class AdChoicesEvent extends Equatable {
  const AdChoicesEvent();

  @override
  List<Object> get props => [];
}

/// User accepted ad consent.
final class AdConsentAccepted extends AdChoicesEvent {
  const AdConsentAccepted();
}

/// User rejected all non-essential ad consent.
final class AdConsentRejected extends AdChoicesEvent {
  const AdConsentRejected();
}

/// User tapped Manage options.
final class AdConsentManageRequested extends AdChoicesEvent {
  const AdConsentManageRequested();
}
