import 'package:flutter/cupertino.dart';
import '../../../theme/app_theme.dart';

class AcousticTreatmentWidget extends StatelessWidget {
  const AcousticTreatmentWidget({super.key});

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
              Icon(CupertinoIcons.waveform, color: AppTheme.audioPurple),
              const SizedBox(width: 12),
              const Text(
                'Acoustic Treatment',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: CupertinoColors.white,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          _buildCategory(context, 'Wall Panels', [
            'Foam Panels',
            'Wooden Diffusers',
            'Bass Traps',
          ], 0),
          const SizedBox(height: 20),
          _buildCategory(context, 'Ceiling', [
            'Hanging Clouds',
            'Studio Panels',
          ], 1),
          const SizedBox(height: 20),
          _buildCategory(context, 'Room Control', [
            'Dry',
            'Balanced',
            'Live',
          ], 1),
        ],
      ),
    );
  }

  Widget _buildCategory(
    BuildContext context,
    String title,
    List<String> options,
    int selectedIndex,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title.toUpperCase(),
          style: TextStyle(
            color: CupertinoColors.systemGrey2,
            fontSize: 12,
            fontWeight: FontWeight.w600,
            letterSpacing: 1.2,
          ),
        ),
        const SizedBox(height: 12),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: List.generate(options.length, (index) {
              final isSelected = index == selectedIndex;
              return Container(
                margin: const EdgeInsets.only(right: 12),
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  color: isSelected
                      ? AppTheme.audioPurple.withValues(alpha: 0.2)
                      : AppTheme.deepStudioBlack,
                  border: Border.all(
                    color: isSelected
                        ? AppTheme.audioPurple
                        : AppTheme.graphitePanel,
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  options[index],
                  style: TextStyle(
                    color: isSelected
                        ? CupertinoColors.white
                        : CupertinoColors.systemGrey,
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                  ),
                ),
              );
            }),
          ),
        ),
      ],
    );
  }
}
