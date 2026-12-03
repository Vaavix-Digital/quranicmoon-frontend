import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_theme.dart';

/// Mint-green informational banner used on auth & onboarding screens.
class AuthInfoBanner extends StatelessWidget {
  const AuthInfoBanner({
    super.key,
    required this.message,
  });

  final String message;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: AppTheme.selectedTileTint,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Text(
        message,
        style: const TextStyle(
          fontSize: 13,
          height: 1.45,
          color: Color(0xFF3E594E),
        ),
      ),
    );
  }
}
