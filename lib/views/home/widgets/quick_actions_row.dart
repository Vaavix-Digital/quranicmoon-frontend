import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_theme.dart';

/// Quick access shortcut tiles and secondary tool pills on HomeView.
class QuickActionsRow extends StatelessWidget {
  const QuickActionsRow({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        Row(
          children: [
            Expanded(
              child: _QuickTile(
                icon: Icons.explore_outlined,
                label: 'Qibla',
              ),
            ),
            SizedBox(width: 10),
            Expanded(
              child: _QuickTile(
                icon: Icons.grain,
                label: 'Tasbih',
              ),
            ),
            SizedBox(width: 10),
            Expanded(
              child: _QuickTile(
                icon: Icons.spa_outlined,
                label: 'Duas',
              ),
            ),
            SizedBox(width: 10),
            Expanded(
              child: _QuickTile(
                icon: Icons.menu_book_outlined,
                label: 'Stories',
              ),
            ),
          ],
        ),
        SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              flex: 4,
              child: _ToolChip(label: 'Zakat calculator'),
            ),
            SizedBox(width: 8),
            Expanded(
              flex: 3,
              child: _ToolChip(label: 'All tools'),
            ),
            SizedBox(width: 8),
            Expanded(
              flex: 3,
              child: _ToolChip(label: 'Duas'),
            ),
          ],
        ),
      ],
    );
  }
}

class _QuickTile extends StatelessWidget {
  const _QuickTile({
    required this.icon,
    required this.label,
  });

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        color: AppTheme.selectedTileTint,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        children: [
          Icon(icon, size: 22, color: AppTheme.primaryGreen),
          const SizedBox(height: 6),
          Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: AppTheme.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}

class _ToolChip extends StatelessWidget {
  const _ToolChip({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppTheme.cardBorder),
      ),
      alignment: Alignment.center,
      child: Text(
        label,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: const TextStyle(
          fontSize: 12.5,
          fontWeight: FontWeight.w500,
          color: AppTheme.textPrimary,
        ),
      ),
    );
  }
}
