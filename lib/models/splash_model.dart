import 'package:equatable/equatable.dart';

import '../core/constants/app_constants.dart';

/// Lifecycle status of the splash initialization flow.
enum SplashStatus { initial, loading, ready }

/// Data model representing the splash screen state.
class SplashModel extends Equatable {
  const SplashModel({
    this.status = SplashStatus.initial,
    this.statusMessage = AppConstants.preparingContent,
  });

  final SplashStatus status;
  final String statusMessage;

  SplashModel copyWith({SplashStatus? status, String? statusMessage}) {
    return SplashModel(
      status: status ?? this.status,
      statusMessage: statusMessage ?? this.statusMessage,
    );
  }

  @override
  List<Object> get props => [status, statusMessage];
}
