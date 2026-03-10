import 'package:flutter/cupertino.dart';
import '../../../theme/app_theme.dart';

class LightingMoodWidget extends StatelessWidget {
  const LightingMoodWidget({super.key});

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
              Icon(CupertinoIcons.lightbulb, color: AppTheme.warmLEDAmber),
              const SizedBox(width: 12),
              const Text(
                'Lighting & Studio Mood',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: CupertinoColors.white,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          _buildLightingMode(context, 'Dark Producer Mode', true),
          const SizedBox(height: 12),
          _buildLightingMode(context, 'Soft Ambient Light', false),
          const SizedBox(height: 12),
          _buildLightingMode(context, 'LED RGB Studio', false),
          const SizedBox(height: 24),
          _buildSlider(context, 'Ambient Darkness', 0.8),
          const SizedBox(height: 20),
          _buildSlider(context, 'LED Intensity', 0.6),
        ],
      ),
    );
  }

  Widget _buildLightingMode(
    BuildContext context,
    String title,
    bool isSelected,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      decoration: BoxDecoration(
        color: isSelected
            ? AppTheme.warmLEDAmber.withValues(alpha: 0.1)
            : AppTheme.deepStudioBlack,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isSelected ? AppTheme.warmLEDAmber : AppTheme.graphitePanel,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: TextStyle(
              color: isSelected
                  ? CupertinoColors.white
                  : CupertinoColors.systemGrey,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            ),
          ),
          if (isSelected)
            Icon(
              CupertinoIcons.checkmark_alt,
              color: AppTheme.warmLEDAmber,
              size: 20,
            ),
        ],
      ),
    );
  }

  Widget _buildSlider(BuildContext context, String title, double value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: const TextStyle(
                color: CupertinoColors.systemGrey,
                fontSize: 14,
              ),
            ),
            Text(
              '${(value * 100).toInt()}%',
              style: TextStyle(
                color: AppTheme.warmLEDAmber,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        CupertinoSlider(
          value: value,
          activeColor: AppTheme.warmLEDAmber,
          onChanged: (v) {},
        ),
      ],
    );
  }
}
