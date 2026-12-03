import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_theme.dart';

/// Circular white back button used across onboarding & auth screens.
class AuthBackButton extends StatelessWidget {
  const AuthBackButton({super.key, this.onTap});

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      shape: const CircleBorder(
        side: BorderSide(color: AppTheme.cardBorder),
      ),
      child: InkWell(
        onTap: onTap ?? () => Navigator.of(context).maybePop(),
        customBorder: const CircleBorder(),
        child: const SizedBox(
          width: 42,
          height: 42,
          child: Icon(
            Icons.chevron_left,
            color: AppTheme.textPrimary,
          ),
        ),
      ),
    );
  }
}
