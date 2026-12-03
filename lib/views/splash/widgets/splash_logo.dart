import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_constants.dart';

/// Rounded-square white container displaying the Quaranicmoon icon.
class SplashLogo extends StatelessWidget {
  const SplashLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 92,
      height: 92,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Image.asset(
        AppConstants.splashIconAsset,
        fit: BoxFit.contain,
      ),
    );
  }
}
