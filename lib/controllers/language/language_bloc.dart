import 'package:flutter_bloc/flutter_bloc.dart';

import '../../models/language_model.dart';
import 'language_event.dart';
import 'language_state.dart';

/// Controller (BLoC) managing language selection and search filtering.
class LanguageBloc extends Bloc<LanguageEvent, LanguageState> {
  LanguageBloc()
      : super(
          const LanguageState(
            languages: _defaultLanguages,
            selectedCode: 'en',
          ),
        ) {
    on<LanguageSelected>(_onSelected);
    on<LanguageSearchChanged>(_onSearchChanged);
  }

  static const List<LanguageModel> _defaultLanguages = [
    LanguageModel(
      code: 'en',
      nativeName: 'English',
      englishName: 'English',
      subtitle: 'Detected from your phone',
    ),
    LanguageModel(code: 'ar', nativeName: 'العربية', englishName: 'Arabic'),
    LanguageModel(code: 'ur', nativeName: 'اردو', englishName: 'Urdu'),
    LanguageModel(
      code: 'id',
      nativeName: 'Bahasa Indonesia',
      englishName: 'Indonesian',
    ),
    LanguageModel(code: 'tr', nativeName: 'Türkçe', englishName: 'Turkish'),
    LanguageModel(code: 'bn', nativeName: 'বাংলা', englishName: 'Bengali'),
    LanguageModel(code: 'fr', nativeName: 'Français', englishName: 'French'),
  ];

  void _onSelected(LanguageSelected event, Emitter<LanguageState> emit) {
    emit(state.copyWith(selectedCode: event.languageCode));
  }

  void _onSearchChanged(
    LanguageSearchChanged event,
    Emitter<LanguageState> emit,
  ) {
    emit(state.copyWith(searchQuery: event.query));
  }
}
