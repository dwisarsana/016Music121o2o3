class StudioProject {
  final String id;
  final String title;
  final String type;
  final int acousticScore;
  final String equipmentDensity;
  final DateTime lastModified;
  final String imageUrl;

  const StudioProject({
    required this.id,
    required this.title,
    required this.type,
    required this.acousticScore,
    required this.equipmentDensity,
    required this.lastModified,
    required this.imageUrl,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'type': type,
      'acousticScore': acousticScore,
      'equipmentDensity': equipmentDensity,
      'lastModified': lastModified.toIso8601String(),
      'imageUrl': imageUrl,
    };
  }

  factory StudioProject.fromJson(Map<String, dynamic> json) {
    return StudioProject(
      id: json['id'],
      title: json['title'],
      type: json['type'],
      acousticScore: json['acousticScore'],
      equipmentDensity: json['equipmentDensity'],
      lastModified: DateTime.parse(json['lastModified']),
      imageUrl: json['imageUrl'],
    );
  }
}
