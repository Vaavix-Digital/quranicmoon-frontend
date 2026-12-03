import 'package:equatable/equatable.dart';

/// Events handled by [PrivacyPromiseBloc].
sealed class PrivacyPromiseEvent extends Equatable {
  const PrivacyPromiseEvent();

  @override
  List<Object> get props => [];
}

/// Toggles anonymous usage statistics preference.
final class HelpImproveAppToggled extends PrivacyPromiseEvent {
  const HelpImproveAppToggled(this.enabled);

  final bool enabled;

  @override
  List<Object> get props => [enabled];
}

/// Toggles personalised ads preference.
final class PersonalisedAdsToggled extends PrivacyPromiseEvent {
  const PersonalisedAdsToggled(this.enabled);

  final bool enabled;

  @override
  List<Object> get props => [enabled];
}
