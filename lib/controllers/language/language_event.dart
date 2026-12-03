import 'package:equatable/equatable.dart';

/// Events handled by [LanguageBloc].
sealed class LanguageEvent extends Equatable {
  const LanguageEvent();

  @override
  List<Object> get props => [];
}

/// Selects a language by its [languageCode].
final class LanguageSelected extends LanguageEvent {
  const LanguageSelected(this.languageCode);

  final String languageCode;

  @override
  List<Object> get props => [languageCode];
}

/// Filters the language list by [query].
final class LanguageSearchChanged extends LanguageEvent {
  const LanguageSearchChanged(this.query);

  final String query;

  @override
  List<Object> get props => [query];
}
