import 'package:flutter/cupertino.dart';
import '../../../theme/app_theme.dart';

class ProducerDeskWidget extends StatelessWidget {
  const ProducerDeskWidget({super.key});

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
              Icon(CupertinoIcons.piano, color: AppTheme.softNeonCyan),
              const SizedBox(width: 12),
              const Text(
                'Producer Desk Setup',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: CupertinoColors.white,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          _buildDropdownOption('Desk Type', 'Mixing Console Desk'),
          const SizedBox(height: 16),
          _buildToggleOption('MIDI Controller', true),
          const SizedBox(height: 16),
          _buildToggleOption('Audio Interface', true),
          const SizedBox(height: 16),
          _buildToggleOption('Rack Gear', false),
          const SizedBox(height: 16),
          _buildToggleOption('Synthesizer', true),
        ],
      ),
    );
  }

  Widget _buildDropdownOption(String title, String value) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      decoration: BoxDecoration(
        color: AppTheme.deepStudioBlack,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.graphitePanel),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(color: CupertinoColors.white, fontSize: 16),
          ),
          Row(
            children: [
              Text(
                value,
                style: TextStyle(color: AppTheme.electricBlue, fontSize: 16),
              ),
              const SizedBox(width: 8),
              Icon(
                CupertinoIcons.chevron_down,
                color: AppTheme.electricBlue,
                size: 16,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildToggleOption(String title, bool value) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: AppTheme.deepStudioBlack,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.graphitePanel),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(color: CupertinoColors.white, fontSize: 16),
          ),
          CupertinoSwitch(
            value: value,
            activeColor: AppTheme.audioPurple,
            onChanged: (v) {},
          ),
        ],
      ),
    );
  }
}
