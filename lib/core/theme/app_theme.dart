import 'package:material_ui/material_ui.dart';

/// Application theme configuration.
abstract final class AppTheme {
  static const Color primaryGreen = Color(0xFF135D47);
  static const Color creamBackground = Color(0xFFF8F6F0);
  static const Color selectedTileTint = Color(0xFFE5F0EB);
  static const Color cardBorder = Color(0xFFE8E5DC);
  static const Color dividerColor = Color(0xFFF0EDE6);
  static const Color textPrimary = Color(0xFF1B1E1C);
  static const Color textSecondary = Color(0xFF6C726E);

  static ThemeData get light => ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: primaryGreen),
        useMaterial3: true,
      );
}
