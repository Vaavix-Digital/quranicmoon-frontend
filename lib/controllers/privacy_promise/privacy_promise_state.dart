import 'package:equatable/equatable.dart';

import '../../models/privacy_promise_model.dart';

/// State emitted by [PrivacyPromiseBloc], wrapping [PrivacyPromiseModel].
final class PrivacyPromiseState extends Equatable {
  const PrivacyPromiseState({required this.preferences});

  final PrivacyPromiseModel preferences;

  PrivacyPromiseState copyWith({PrivacyPromiseModel? preferences}) {
    return PrivacyPromiseState(preferences: preferences ?? this.preferences);
  }

  @override
  List<Object> get props => [preferences];
}
