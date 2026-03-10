import '../models/studio_project.dart';

class MockData {
  static final StudioProject defaultLastProject = StudioProject(
    id: 'proj_01',
    title: 'Alpha Mix Room',
    type: 'Professional Mixing Studio',
    acousticScore: 92,
    equipmentDensity: 'High',
    lastModified: DateTime.now().subtract(const Duration(hours: 2)),
    imageUrl:
        'assets/mock/studio1.jpg', // We will not actually load an image, just render a color/gradient in UI
  );

  static final List<StudioProject> defaultHistory = [
    defaultLastProject,
    StudioProject(
      id: 'proj_02',
      title: 'Bedroom Beats',
      type: 'Beat Maker Studio',
      acousticScore: 78,
      equipmentDensity: 'Medium',
      lastModified: DateTime.now().subtract(const Duration(days: 2)),
      imageUrl: 'assets/mock/studio2.jpg',
    ),
    StudioProject(
      id: 'proj_03',
      title: 'Podcast Hub',
      type: 'Podcast + Music Hybrid',
      acousticScore: 85,
      equipmentDensity: 'Low',
      lastModified: DateTime.now().subtract(const Duration(days: 5)),
      imageUrl: 'assets/mock/studio3.jpg',
    ),
  ];

  static final List<Map<String, String>> inspirationPresets = [
    {'title': 'Vocal Booth', 'icon': 'mic'},
    {'title': 'Producer Studio', 'icon': 'headphones'},
    {'title': 'Music Production Desk', 'icon': 'slider_horizontal_3'},
    {'title': 'Live Recording Room', 'icon': 'guitars'},
    {'title': 'Mixing & Mastering Studio', 'icon': 'dial'},
    {'title': 'Instrument Recording Room', 'icon': 'piano'},
    {'title': 'Electronic Music Lab', 'icon': 'waveform'},
  ];
}
