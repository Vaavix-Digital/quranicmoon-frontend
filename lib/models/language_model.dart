import 'package:equatable/equatable.dart';

/// Data model representing a selectable app language.
class LanguageModel extends Equatable {
  const LanguageModel({
    required this.code,
    required this.nativeName,
    required this.englishName,
    this.subtitle,
  });

  final String code;
  final String nativeName;
  final String englishName;
  final String? subtitle;

  @override
  List<Object?> get props => [code, nativeName, englishName, subtitle];
}
