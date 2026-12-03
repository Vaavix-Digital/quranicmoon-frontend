import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_theme.dart';

/// Rounded search input for filtering languages.
class LanguageSearchField extends StatelessWidget {
  const LanguageSearchField({
    super.key,
    required this.onChanged,
  });

  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return TextField(
      onChanged: onChanged,
      style: const TextStyle(fontSize: 14.5, color: AppTheme.textPrimary),
      decoration: InputDecoration(
        hintText: 'Search languages',
        hintStyle: const TextStyle(
          fontSize: 14.5,
          color: Color(0xFF8A8F8B),
        ),
        prefixIcon: const Icon(
          Icons.search,
          color: Color(0xFF7D827E),
          size: 20,
        ),
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppTheme.cardBorder),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppTheme.primaryGreen),
        ),
      ),
    );
  }
}
