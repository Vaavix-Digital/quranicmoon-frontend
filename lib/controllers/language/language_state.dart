import 'package:equatable/equatable.dart';

import '../../models/language_model.dart';

/// State emitted by [LanguageBloc].
final class LanguageState extends Equatable {
  const LanguageState({
    required this.languages,
    required this.selectedCode,
    this.searchQuery = '',
  });

  final List<LanguageModel> languages;
  final String selectedCode;
  final String searchQuery;

  List<LanguageModel> get filteredLanguages {
    final query = searchQuery.trim().toLowerCase();
    if (query.isEmpty) return languages;
    return languages.where((language) {
      return language.nativeName.toLowerCase().contains(query) ||
          language.englishName.toLowerCase().contains(query);
    }).toList();
  }

  LanguageState copyWith({
    List<LanguageModel>? languages,
    String? selectedCode,
    String? searchQuery,
  }) {
    return LanguageState(
      languages: languages ?? this.languages,
      selectedCode: selectedCode ?? this.selectedCode,
      searchQuery: searchQuery ?? this.searchQuery,
    );
  }

  @override
  List<Object> get props => [languages, selectedCode, searchQuery];
}
