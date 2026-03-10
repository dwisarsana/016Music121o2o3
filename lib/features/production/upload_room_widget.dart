import 'package:flutter/cupertino.dart';
import '../../../theme/app_theme.dart';

class UploadRoomWidget extends StatelessWidget {
  const UploadRoomWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24.0),
      decoration: AppTheme.panelDecoration.copyWith(
        border: Border.all(color: AppTheme.electricBlue.withValues(alpha: 0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const Text(
            'Upload your studio space',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: CupertinoColors.white,
            ),
          ),
          const SizedBox(height: 20),
          Container(
            height: 200,
            width: double.infinity,
            decoration: BoxDecoration(
              color: AppTheme.deepStudioBlack,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: AppTheme.audioPurple.withValues(alpha: 0.5),
                style: BorderStyle.solid,
                width: 2,
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  CupertinoIcons.camera,
                  size: 48,
                  color: AppTheme.electricBlue,
                ),
                const SizedBox(height: 12),
                Text(
                  'Tap to capture or upload',
                  style: TextStyle(color: CupertinoColors.systemGrey),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
