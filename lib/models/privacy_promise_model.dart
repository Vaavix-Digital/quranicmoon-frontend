import 'package:equatable/equatable.dart';

/// Data model representing the user's privacy preferences.
class PrivacyPromiseModel extends Equatable {
  const PrivacyPromiseModel({
    this.helpImproveApp = true,
    this.personalisedAds = false,
  });

  final bool helpImproveApp;
  final bool personalisedAds;

  PrivacyPromiseModel copyWith({
    bool? helpImproveApp,
    bool? personalisedAds,
  }) {
    return PrivacyPromiseModel(
      helpImproveApp: helpImproveApp ?? this.helpImproveApp,
      personalisedAds: personalisedAds ?? this.personalisedAds,
    );
  }

  @override
  List<Object> get props => [helpImproveApp, personalisedAds];
}
