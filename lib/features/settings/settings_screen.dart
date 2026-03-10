import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';
import '../../services/shared_preferences_service.dart';
import '../../theme/app_theme.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: AppTheme.deepStudioBlack,
      child: CustomScrollView(
        slivers: [
          const CupertinoSliverNavigationBar(
            largeTitle: Text('Studio Controls'),
            backgroundColor: AppTheme.deepStudioBlack,
            border: null,
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildSectionTitle('Appearance Mode'),
                  const SizedBox(height: 12),
                  _buildAppearanceControls(context),
                  const SizedBox(height: 32),
                  _buildSectionTitle('Animation Level'),
                  const SizedBox(height: 12),
                  _buildAnimationControls(context),
                  const SizedBox(height: 32),
                  _buildSectionTitle('Feedback & Data'),
                  const SizedBox(height: 12),
                  _buildHapticFeedbackToggle(context),
                  const SizedBox(height: 16),
                  _buildClearDataButton(context),
                  const SizedBox(height: 48),
                  _buildAboutSection(),
                  const SizedBox(height: 100), // bottom padding for nav bar
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title.toUpperCase(),
      style: TextStyle(
        color: CupertinoColors.systemGrey,
        fontSize: 13,
        fontWeight: FontWeight.w600,
        letterSpacing: 1.2,
      ),
    );
  }

  Widget _buildAppearanceControls(BuildContext context) {
    final prefs = Provider.of<SharedPreferencesService>(context);
    return Container(
      decoration: AppTheme.panelDecoration,
      width: double.infinity,
      child: CupertinoSegmentedControl<String>(
        padding: const EdgeInsets.all(8),
        selectedColor: AppTheme.audioPurple,
        unselectedColor: const Color(0x00000000), // Transparent
        borderColor: AppTheme.graphitePanel,
        pressedColor: AppTheme.audioPurple.withValues(alpha: 0.2),
        groupValue: prefs.appearanceMode,
        onValueChanged: (value) {
          prefs.setAppearanceMode(value);
        },
        children: {
          'dark_studio': Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
            child: Text(
              'Dark',
              style: TextStyle(
                color: prefs.appearanceMode == 'dark_studio'
                    ? CupertinoColors.white
                    : CupertinoColors.systemGrey,
              ),
            ),
          ),
          'neon_studio': Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
            child: Text(
              'Neon',
              style: TextStyle(
                color: prefs.appearanceMode == 'neon_studio'
                    ? CupertinoColors.white
                    : CupertinoColors.systemGrey,
              ),
            ),
          ),
          'analog_warm': Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
            child: Text(
              'Analog',
              style: TextStyle(
                color: prefs.appearanceMode == 'analog_warm'
                    ? CupertinoColors.white
                    : CupertinoColors.systemGrey,
              ),
            ),
          ),
        },
      ),
    );
  }

  Widget _buildAnimationControls(BuildContext context) {
    final prefs = Provider.of<SharedPreferencesService>(context);
    return Container(
      decoration: AppTheme.panelDecoration,
      width: double.infinity,
      child: CupertinoSegmentedControl<String>(
        padding: const EdgeInsets.all(8),
        selectedColor: AppTheme.electricBlue,
        unselectedColor: const Color(0x00000000), // Transparent
        borderColor: AppTheme.graphitePanel,
        pressedColor: AppTheme.electricBlue.withValues(alpha: 0.2),
        groupValue: prefs.animationMode,
        onValueChanged: (value) {
          prefs.setAnimationMode(value);
        },
        children: {
          'subtle': Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
            child: Text(
              'Subtle',
              style: TextStyle(
                color: prefs.animationMode == 'subtle'
                    ? CupertinoColors.black
                    : CupertinoColors.systemGrey,
              ),
            ),
          ),
          'balanced': Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
            child: Text(
              'Balanced',
              style: TextStyle(
                color: prefs.animationMode == 'balanced'
                    ? CupertinoColors.black
                    : CupertinoColors.systemGrey,
              ),
            ),
          ),
          'dynamic': Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
            child: Text(
              'Dynamic',
              style: TextStyle(
                color: prefs.animationMode == 'dynamic'
                    ? CupertinoColors.black
                    : CupertinoColors.systemGrey,
              ),
            ),
          ),
        },
      ),
    );
  }

  Widget _buildHapticFeedbackToggle(BuildContext context) {
    final prefs = Provider.of<SharedPreferencesService>(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: AppTheme.panelDecoration,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text(
            'Haptic Feedback',
            style: TextStyle(color: CupertinoColors.white, fontSize: 16),
          ),
          CupertinoSwitch(
            value: prefs.hapticFeedback,
            activeColor: AppTheme.audioPurple,
            onChanged: (value) {
              prefs.setHapticFeedback(value);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildClearDataButton(BuildContext context) {
    final prefs = Provider.of<SharedPreferencesService>(context, listen: false);
    return Container(
      width: double.infinity,
      decoration: AppTheme.panelDecoration,
      child: CupertinoButton(
        onPressed: () {
          // Typically would show a dialog here
          prefs.clearAllData();
        },
        child: const Text(
          'Reset All Data',
          style: TextStyle(
            color: CupertinoColors.systemRed,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  Widget _buildAboutSection() {
    return Center(
      child: Column(
        children: [
          Icon(
            CupertinoIcons.waveform_path_badge_plus,
            color: AppTheme.electricBlue,
            size: 48,
          ),
          const SizedBox(height: 16),
          Text(
            'Music Studio AI',
            style: TextStyle(
              color: CupertinoColors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Acoustic Space Creation Lab',
            style: TextStyle(color: CupertinoColors.systemGrey, fontSize: 14),
          ),
          const SizedBox(height: 8),
          Text(
            'Version 1.0.0',
            style: TextStyle(color: CupertinoColors.systemGrey2, fontSize: 12),
          ),
        ],
      ),
    );
  }
}
