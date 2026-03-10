import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';
import '../../../theme/app_theme.dart';
import '../../../services/shared_preferences_service.dart';
import '../../../models/studio_project.dart';

class FinalReviewWidget extends StatelessWidget {
  const FinalReviewWidget({super.key});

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
              Icon(CupertinoIcons.star_fill, color: AppTheme.warmLEDAmber),
              const SizedBox(width: 12),
              const Text(
                'Final Studio Review',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: CupertinoColors.white,
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          _buildReviewMetric('Acoustic Balance Score', '94%'),
          const SizedBox(height: 16),
          _buildReviewMetric('Monitoring Accuracy', 'Optimal'),
          const SizedBox(height: 16),
          _buildReviewMetric('Equipment Density', 'High'),
          const SizedBox(height: 16),
          _buildReviewMetric('Creative Comfort Rating', '98%'),
          const SizedBox(height: 32),
          SizedBox(
            width: double.infinity,
            child: CupertinoButton(
              color: AppTheme.audioPurple,
              borderRadius: BorderRadius.circular(16),
              onPressed: () {
                final newProject = StudioProject(
                  id: DateTime.now().millisecondsSinceEpoch.toString(),
                  title: 'New Custom Studio',
                  type: 'Professional Mixing Studio',
                  acousticScore: 94,
                  equipmentDensity: 'High',
                  lastModified: DateTime.now(),
                  imageUrl: '',
                );
                Provider.of<SharedPreferencesService>(context, listen: false).addProjectToHistory(newProject);

                showCupertinoDialog(
                  context: context,
                  builder: (context) => CupertinoAlertDialog(
                    title: const Text('Saved successfully'),
                    content: const Text('Your studio design has been saved to your history.'),
                    actions: [
                      CupertinoDialogAction(
                        child: const Text('OK'),
                        onPressed: () => Navigator.of(context).pop(),
                      ),
                    ],
                  ),
                );
              },
              child: const Text(
                'Save Studio Design',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: CupertinoButton(
              color: AppTheme.graphitePanel,
              borderRadius: BorderRadius.circular(16),
              onPressed: () {},
              child: Text(
                'Edit Again',
                style: TextStyle(
                  color: CupertinoColors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildReviewMetric(String title, String value) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: AppTheme.deepStudioBlack,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.graphitePanel),
      ),
      child: Row(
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
            value,
            style: TextStyle(
              color: AppTheme.softNeonCyan,
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }
}
