// MODELO: cada campo representa uma informação do cadastro de jogo.
class Game {
  final String id;
  final String title;
  final String developer;
  final int releaseYear;
  final List<String> platforms;
  final List<String> genres;
  final String? synopsis;
  final String? coverPath;
  final double? rating;
  final String status; // 'backlog', 'playing', 'completed'
  final bool favorite;
  final String? personalReview;
  final DateTime dateAdded;
  final DateTime? dateCompleted;

  Game({
    required this.id,
    required this.title,
    required this.developer,
    required this.releaseYear,
    required this.platforms,
    required this.genres,
    this.synopsis,
    this.coverPath,
    this.rating,
    this.status = 'backlog',
    this.favorite = false,
    this.personalReview,
    required this.dateAdded,
    this.dateCompleted,
  });

  Map<String, dynamic> toMap() => {
    'id': id,
    'title': title,
    'developer': developer,
    'releaseYear': releaseYear,
    'platforms': platforms,
    'genres': genres,
    'synopsis': synopsis,
    'coverPath': coverPath,
    'rating': rating,
    'status': status,
    'favorite': favorite ? 1 : 0,
    'personalReview': personalReview,
    'dateAdded': dateAdded.toIso8601String(),
    'dateCompleted': dateCompleted?.toIso8601String(),
  };

  factory Game.fromMap(Map<String, dynamic> m) => Game(
    id: m['id'] as String,
    title: m['title'] as String,
    developer: m['developer'] as String,
    releaseYear: m['releaseYear'] as int,
    platforms: List<String>.from(m['platforms'] as List),
    genres: List<String>.from(m['genres'] as List),
    synopsis: m['synopsis'] as String?,
    coverPath: m['coverPath'] as String?,
    rating: (m['rating'] as num?)?.toDouble(),
    status: m['status'] as String,
    favorite: (m['favorite'] as int) == 1,
    personalReview: m['personalReview'] as String?,
    dateAdded: DateTime.parse(m['dateAdded'] as String),
    dateCompleted: m['dateCompleted'] != null ? DateTime.parse(m['dateCompleted'] as String) : null,
  );
}
