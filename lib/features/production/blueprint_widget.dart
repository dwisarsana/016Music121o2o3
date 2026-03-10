import 'package:flutter/cupertino.dart';
import '../../../theme/app_theme.dart';

class BlueprintWidget extends StatelessWidget {
  const BlueprintWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24.0),
      decoration: AppTheme.panelDecoration,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                CupertinoIcons.square_grid_2x2,
                color: AppTheme.electricBlue,
              ),
              const SizedBox(width: 12),
              const Text(
                'Studio Layout Blueprint',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: CupertinoColors.white,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Container(
            height: 250,
            width: double.infinity,
            decoration: BoxDecoration(
              color: AppTheme.deepStudioBlack,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: AppTheme.electricBlue.withValues(alpha: 0.2),
              ),
              // Replaced AssetImage with a subtle gradient to avoid missing asset errors.
              gradient: LinearGradient(
                colors: [
                  AppTheme.deepStudioBlack,
                  AppTheme.electricBlue.withValues(alpha: 0.1),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Stack(
              children: [
                _buildMockZone(context, 40, 40, 'Desk', AppTheme.audioPurple),
                _buildMockZone(
                  context,
                  150,
                  60,
                  'Vocal Booth',
                  AppTheme.electricBlue,
                ),
                _buildMockZone(
                  context,
                  20,
                  140,
                  'Monitors',
                  AppTheme.softNeonCyan,
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Drag elements to position zones',
            style: TextStyle(color: CupertinoColors.systemGrey, fontSize: 13),
          ),
        ],
      ),
    );
  }

  Widget _buildMockZone(
    BuildContext context,
    double x,
    double y,
    String label,
    Color color,
  ) {
    return Positioned(
      left: x,
      top: y,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.2),
          border: Border.all(color: color),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: color,
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
