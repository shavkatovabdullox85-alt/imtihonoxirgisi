class Game {
  final String id;
  final String title;
  final String category;
  final double rating;
  final String coverImage;
  final String description;
  final String size;
  final String developer;
  final bool isInstalled;
  final String? version;

  Game({
    required this.id,
    required this.title,
    required this.category,
    required this.rating,
    required this.coverImage,
    required this.description,
    required this.size,
    required this.developer,
    this.isInstalled = false,
    this.version,
  });

  factory Game.fromJson(Map<String, dynamic> json) {
    return Game(
      id: json['id'],
      title: json['title'],
      category: json['category'],
      rating: json['rating'].toDouble(),
      coverImage: json['cover_image'],
      description: json['description'],
      size: json['size'],
      developer: json['developer'],
      isInstalled: json['is_installed'] ?? false,
      version: json['version'],
    );
  }
}
