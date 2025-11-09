class ExperienceModel {
  final int id;
  final String name;
  final String tagline;
  final String description;
  final String imageUrl;

  ExperienceModel({
    required this.id,
    required this.name,
    required this.tagline,
    required this.description,
    required this.imageUrl,
  });

  factory ExperienceModel.fromJson(Map<String, dynamic> j) {
    return ExperienceModel(
      id: (j['id'] ?? 0) as int,
      name: (j['name'] ?? '') as String,
      tagline: (j['tagline'] ?? '') as String,
      description: (j['description'] ?? '') as String,
      imageUrl: (j['image_url'] ?? '') as String,
    );
  }
}