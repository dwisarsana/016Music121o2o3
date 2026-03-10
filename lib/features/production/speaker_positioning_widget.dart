import 'package:flutter/cupertino.dart';
import '../../../theme/app_theme.dart';

class SpeakerPositioningWidget extends StatelessWidget {
  const SpeakerPositioningWidget({super.key});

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
              Icon(CupertinoIcons.speaker_2, color: AppTheme.electricBlue),
              const SizedBox(width: 12),
              const Text(
                'Monitoring Position',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: CupertinoColors.white,
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          _buildSliderOption(context, 'Speaker Placement Width', 0.6),
          const SizedBox(height: 20),
          _buildSliderOption(context, 'Listening Distance', 0.4),
          const SizedBox(height: 20),
          _buildSliderOption(context, 'Subwoofer Level', 0.7),
          const SizedBox(height: 30),
          Center(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              decoration: BoxDecoration(
                color: AppTheme.electricBlue.withValues(alpha: 0.1),
                border: Border.all(
                  color: AppTheme.electricBlue.withValues(alpha: 0.3),
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    CupertinoIcons.checkmark_alt_circle_fill,
                    color: AppTheme.electricBlue,
                    size: 20,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'Optimal Triangle Aligned',
                    style: TextStyle(
                      color: AppTheme.electricBlue,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSliderOption(BuildContext context, String title, double value) {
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
                color: AppTheme.audioPurple,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        CupertinoSlider(
          value: value,
          activeColor: AppTheme.audioPurple,
          thumbColor: CupertinoColors.white,
          onChanged: (v) {},
        ),
      ],
    );
  }
}
