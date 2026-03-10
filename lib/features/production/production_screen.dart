import 'package:flutter/cupertino.dart';
import '../../theme/app_theme.dart';
import 'upload_room_widget.dart';
import 'blueprint_widget.dart';
import 'acoustic_treatment_widget.dart';
import 'producer_desk_widget.dart';
import 'speaker_positioning_widget.dart';
import 'lighting_mood_widget.dart';
import 'before_after_widget.dart';
import 'acoustic_simulation_widget.dart';
import 'final_review_widget.dart';

class ProductionScreen extends StatelessWidget {
  const ProductionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: AppTheme.deepStudioBlack,
      navigationBar: const CupertinoNavigationBar(
        middle: Text('Studio Creation Lab'),
        backgroundColor: AppTheme.deepStudioBlack,
        border: null,
      ),
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 16.0),
          child: Column(
            children: const [
              UploadRoomWidget(),
              SizedBox(height: 24),
              BlueprintWidget(),
              SizedBox(height: 24),
              AcousticTreatmentWidget(),
              SizedBox(height: 24),
              ProducerDeskWidget(),
              SizedBox(height: 24),
              SpeakerPositioningWidget(),
              SizedBox(height: 24),
              LightingMoodWidget(),
              SizedBox(height: 24),
              BeforeAfterWidget(),
              SizedBox(height: 24),
              AcousticSimulationWidget(),
              SizedBox(height: 24),
              FinalReviewWidget(),
              SizedBox(height: 80), // bottom padding for nav bar
            ],
          ),
        ),
      ),
    );
  }
}
