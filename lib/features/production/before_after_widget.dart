import 'package:flutter/cupertino.dart';
import '../../../theme/app_theme.dart';

class BeforeAfterWidget extends StatefulWidget {
  const BeforeAfterWidget({super.key});

  @override
  State<BeforeAfterWidget> createState() => _BeforeAfterWidgetState();
}

class _BeforeAfterWidgetState extends State<BeforeAfterWidget> {
  double _sliderValue = 0.5;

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
                CupertinoIcons.square_split_2x1,
                color: AppTheme.audioPurple,
              ),
              const SizedBox(width: 12),
              const Text(
                'Before / After Compare',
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
              border: Border.all(color: AppTheme.graphitePanel),
            ),
            child: Stack(
              children: [
                // Mock After
                Container(
                  decoration: BoxDecoration(
                    color: AppTheme.audioPurple.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  alignment: Alignment.centerRight,
                  padding: const EdgeInsets.all(16),
                  child: Text(
                    'After',
                    style: TextStyle(
                      color: AppTheme.electricBlue,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                // Mock Before
                FractionallySizedBox(
                  widthFactor: _sliderValue,
                  child: Container(
                    decoration: BoxDecoration(
                      color: AppTheme.graphitePanel,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(16),
                        bottomLeft: Radius.circular(16),
                      ),
                    ),
                    alignment: Alignment.centerLeft,
                    padding: const EdgeInsets.all(16),
                    child: Text(
                      'Before',
                      style: TextStyle(
                        color: CupertinoColors.systemGrey,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                // Slider Handle
                Align(
                  alignment: FractionalOffset(_sliderValue, 0.5),
                  child: GestureDetector(
                    onHorizontalDragUpdate: (details) {
                      setState(() {
                        _sliderValue +=
                            details.primaryDelta! / context.size!.width;
                        _sliderValue = _sliderValue.clamp(0.0, 1.0);
                      });
                    },
                    child: Container(
                      width: 4,
                      height: double.infinity,
                      color: AppTheme.electricBlue,
                      alignment: Alignment.center,
                      child: Container(
                        width: 24,
                        height: 48,
                        decoration: BoxDecoration(
                          color: CupertinoColors.white,
                          borderRadius: BorderRadius.circular(8),
                          boxShadow: [
                            BoxShadow(
                              color: AppTheme.electricBlue,
                              blurRadius: 10,
                              spreadRadius: 2,
                            ),
                          ],
                        ),
                        child: Icon(
                          CupertinoIcons.chevron_left_2,
                          size: 16,
                          color: AppTheme.deepStudioBlack,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
