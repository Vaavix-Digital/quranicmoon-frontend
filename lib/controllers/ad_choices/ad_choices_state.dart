import 'package:equatable/equatable.dart';

import '../../models/ad_choices_model.dart';

/// State emitted by [AdChoicesBloc], wrapping [AdChoicesModel].
final class AdChoicesState extends Equatable {
  const AdChoicesState({required this.adChoices});

  final AdChoicesModel adChoices;

  AdChoicesState copyWith({AdChoicesModel? adChoices}) {
    return AdChoicesState(adChoices: adChoices ?? this.adChoices);
  }

  @override
  List<Object> get props => [adChoices];
}
