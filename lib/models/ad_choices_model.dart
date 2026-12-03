import 'package:equatable/equatable.dart';

/// Consent decision options for the Ad Choices screen.
enum AdConsentChoice { undecided, accepted, rejected, managing }

/// Data model representing the user's ad consent state.
class AdChoicesModel extends Equatable {
  const AdChoicesModel({
    this.choice = AdConsentChoice.undecided,
  });

  final AdConsentChoice choice;

  AdChoicesModel copyWith({AdConsentChoice? choice}) {
    return AdChoicesModel(choice: choice ?? this.choice);
  }

  @override
  List<Object> get props => [choice];
}
