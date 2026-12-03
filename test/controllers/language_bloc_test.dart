import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quaranicmoon/controllers/language/language_bloc.dart';
import 'package:quaranicmoon/controllers/language/language_event.dart';
import 'package:quaranicmoon/controllers/language/language_state.dart';

void main() {
  group('LanguageBloc', () {
    test('initial state selects English with 7 languages', () {
      final bloc = LanguageBloc();
      expect(bloc.state.selectedCode, 'en');
      expect(bloc.state.languages.length, 7);
      bloc.close();
    });

    blocTest<LanguageBloc, LanguageState>(
      'updates selectedCode when LanguageSelected is added',
      build: LanguageBloc.new,
      act: (bloc) => bloc.add(const LanguageSelected('ar')),
      expect: () => [
        isA<LanguageState>().having((s) => s.selectedCode, 'selectedCode', 'ar'),
      ],
    );

    blocTest<LanguageBloc, LanguageState>(
      'filters languages when LanguageSearchChanged is added',
      build: LanguageBloc.new,
      act: (bloc) => bloc.add(const LanguageSearchChanged('turk')),
      expect: () => [
        isA<LanguageState>()
            .having((s) => s.filteredLanguages.length, 'filtered count', 1)
            .having(
              (s) => s.filteredLanguages.first.code,
              'filtered code',
              'tr',
            ),
      ],
    );
  });
}
