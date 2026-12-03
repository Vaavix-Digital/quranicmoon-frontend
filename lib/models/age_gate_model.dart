import 'package:equatable/equatable.dart';

/// Age group options for the onboarding age gate.
enum AgeGroup { underAge, ofAge }

/// Data model representing the age confirmation state.
class AgeGateModel extends Equatable {
  const AgeGateModel({
    this.selectedGroup,
    this.ageThreshold = 13,
  });

  final AgeGroup? selectedGroup;
  final int ageThreshold;

  AgeGateModel copyWith({AgeGroup? selectedGroup}) {
    return AgeGateModel(
      selectedGroup: selectedGroup ?? this.selectedGroup,
      ageThreshold: ageThreshold,
    );
  }

  @override
  List<Object?> get props => [selectedGroup, ageThreshold];
}
