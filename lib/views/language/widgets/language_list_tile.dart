import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_theme.dart';
import '../../../models/language_model.dart';

/// Single language row inside the language selection card.
class LanguageListTile extends StatelessWidget {
  const LanguageListTile({
    super.key,
    required this.language,
    required this.isSelected,
    required this.onTap,
  });

  final LanguageModel language;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: isSelected ? AppTheme.selectedTileTint : Colors.white,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      language.nativeName,
                      style: TextStyle(
                        fontSize: 15.5,
                        fontWeight:
                            isSelected ? FontWeight.w600 : FontWeight.w500,
                        color: isSelected
                            ? AppTheme.primaryGreen
                            : const Color(0xFF1F2421),
                      ),
                    ),
                    if (language.subtitle != null) ...[
                      const SizedBox(height: 2),
                      Text(
                        language.subtitle!,
                        style: TextStyle(
                          fontSize: 12.5,
                          color: isSelected
                              ? const Color(0xFF5D7A6E)
                              : AppTheme.textSecondary,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              if (isSelected)
                const Icon(
                  Icons.check,
                  color: AppTheme.primaryGreen,
                  size: 20,
                )
              else
                Text(
                  language.englishName,
                  style: const TextStyle(
                    fontSize: 13,
                    color: Color(0xFF7A7F7B),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
