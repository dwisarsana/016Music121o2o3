import 'package:flutter/cupertino.dart';
import '../../theme/app_theme.dart';
import 'package:provider/provider.dart';
import '../../services/shared_preferences_service.dart';
import '../../mock/mock_data.dart';
import '../../models/studio_project.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: AppTheme.deepStudioBlack,
      child: CustomScrollView(
        slivers: [
          const CupertinoSliverNavigationBar(
            largeTitle: Text('Studio Lab'),
            backgroundColor: AppTheme.deepStudioBlack,
            border: null,
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Design your perfect sound space.',
                    style: TextStyle(
                      color: CupertinoColors.systemGrey,
                      fontSize: 16,
                      fontFamily: '.SF Pro Text',
                    ),
                  ),
                  const SizedBox(height: 30),
                  Consumer<SharedPreferencesService>(
                    builder: (context, prefsService, child) {
                      final project = prefsService.lastProject;
                      if (project == null) {
                        return const SizedBox.shrink();
                      }
                      return _buildHeroCard(context, project);
                    },
                  ),
                  const SizedBox(height: 30),
                  _buildQuickActions(context),
                  const SizedBox(height: 40),
                  Text(
                    'Studio Inspiration',
                    style: TextStyle(
                      color: CupertinoColors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      fontFamily: '.SF Pro Display',
                    ),
                  ),
                  const SizedBox(height: 15),
                  _buildInspirationCarousel(),
                  const SizedBox(height: 100), // bottom padding for nav bar
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeroCard(BuildContext context, StudioProject project) {
    return Container(
      width: double.infinity,
      decoration: AppTheme.glassCardDecoration,
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Last Project',
                style: TextStyle(
                  color: AppTheme.electricBlue,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1.2,
                ),
              ),
              Icon(
                CupertinoIcons.waveform_path,
                color: AppTheme.electricBlue.withValues(alpha: 0.8),
                size: 20,
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            project.title,
            style: const TextStyle(
              color: CupertinoColors.white,
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            project.type,
            style: TextStyle(color: CupertinoColors.systemGrey, fontSize: 16),
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildMetric('Score', '${project.acousticScore}'),
              _buildMetric('Density', project.equipmentDensity),
              _buildMetric('Modified', '2h ago'),
            ],
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            child: CupertinoButton(
              color: AppTheme.audioPurple,
              borderRadius: BorderRadius.circular(16.0),
              onPressed: () {
                // Mock continue
              },
              child: const Text(
                'Continue Designing',
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMetric(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label.toUpperCase(),
          style: TextStyle(
            color: CupertinoColors.systemGrey2,
            fontSize: 10,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.0,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            color: CupertinoColors.white,
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  Widget _buildQuickActions(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _buildActionButton(
            context,
            'Create New Studio',
            CupertinoIcons.add,
            AppTheme.electricBlue,
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: _buildActionButton(
            context,
            'View History',
            CupertinoIcons.square_list,
            AppTheme.audioPurple,
          ),
        ),
      ],
    );
  }

  Widget _buildActionButton(
    BuildContext context,
    String title,
    IconData icon,
    Color color,
  ) {
    return Container(
      decoration: AppTheme.glowDecoration(
        color,
      ).copyWith(color: AppTheme.graphitePanel.withValues(alpha: 0.5)),
      child: CupertinoButton(
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
        onPressed: () {
          // Action
        },
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color, size: 28),
            const SizedBox(height: 8),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: CupertinoColors.white,
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInspirationCarousel() {
    return SizedBox(
      height: 140,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: MockData.inspirationPresets.length,
        itemBuilder: (context, index) {
          final preset = MockData.inspirationPresets[index];
          // We map the string icon name to an actual CupertinoIcon
          IconData iconData = CupertinoIcons.music_mic;
          if (preset['icon'] == 'headphones')
            iconData = CupertinoIcons.headphones;
          if (preset['icon'] == 'slider_horizontal_3')
            iconData = CupertinoIcons.slider_horizontal_3;
          if (preset['icon'] == 'guitars') iconData = CupertinoIcons.guitars;
          if (preset['icon'] == 'dial') iconData = CupertinoIcons.dial;
          if (preset['icon'] == 'piano') iconData = CupertinoIcons.piano;
          if (preset['icon'] == 'waveform')
            iconData = CupertinoIcons.waveform_path;

          return Container(
            width: 120,
            margin: const EdgeInsets.only(right: 16),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [AppTheme.graphitePanel, AppTheme.deepStudioBlack],
              ),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: AppTheme.audioPurple.withValues(alpha: 0.3),
                width: 1,
              ),
            ),
            child: CupertinoButton(
              padding: EdgeInsets.zero,
              onPressed: () {},
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: AppTheme.audioPurple.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        iconData,
                        color: AppTheme.audioPurple,
                        size: 24,
                      ),
                    ),
                    const Spacer(),
                    Text(
                      preset['title']!,
                      style: const TextStyle(
                        color: CupertinoColors.white,
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        height: 1.2,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
