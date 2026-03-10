import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';
import '../../services/shared_preferences_service.dart';
import '../../theme/app_theme.dart';
import '../../models/studio_project.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: AppTheme.deepStudioBlack,
      child: Consumer<SharedPreferencesService>(
        builder: (context, prefsService, child) {
          final _projects = prefsService.history;

          return CustomScrollView(
            slivers: [
              const CupertinoSliverNavigationBar(
                largeTitle: Text('Studio Archive'),
                backgroundColor: AppTheme.deepStudioBlack,
                border: null,
              ),
              if (_projects.isEmpty)
                SliverFillRemaining(
                  child: Center(
                    child: Text(
                      'No saved studios yet.',
                      style: TextStyle(color: CupertinoColors.systemGrey),
                    ),
                  ),
                )
              else
                SliverPadding(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                  sliver: SliverList(
                    delegate: SliverChildBuilderDelegate(
                      (context, index) {
                        final project = _projects[index];
                        return _buildHistoryCard(context, project, index, prefsService);
                      },
                      childCount: _projects.length,
                    ),
                  ),
                ),
              const SliverPadding(padding: EdgeInsets.only(bottom: 100)),
            ],
          );
        },
      ),
    );
  }

  Widget _buildHistoryCard(
    BuildContext context,
    StudioProject project,
    int index,
    SharedPreferencesService prefsService,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: AppTheme.panelDecoration,
      clipBehavior: Clip.hardEdge,
      child: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      project.title,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: CupertinoColors.white,
                      ),
                    ),
                    CupertinoButton(
                      padding: EdgeInsets.zero,
                      minimumSize: Size.zero,
                      onPressed: () => prefsService.deleteProjectFromHistory(index),
                      child: Icon(
                        CupertinoIcons.trash,
                        color: CupertinoColors.systemRed.withValues(alpha: 0.8),
                        size: 20,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  project.type,
                  style: TextStyle(
                    color: CupertinoColors.systemGrey,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildMetric('Score', '${project.acousticScore}'),
                    _buildMetric('Density', project.equipmentDensity),
                    _buildMetric(
                      'Date',
                      '${project.lastModified.day}/${project.lastModified.month}/${project.lastModified.year}',
                    ),
                  ],
                ),
              ],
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
          style: TextStyle(
            color: AppTheme.electricBlue,
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
