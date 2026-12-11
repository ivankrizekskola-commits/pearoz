enum MangaStatus { ongoing, completed }

class Manga {
  Manga({
    required this.id,
    required this.title,
    required this.year,
    required this.status,
    required this.genre,
    required this.rating,
    this.read = false,
    this.favorite = false,
  });

  final int id;
  final String title;
  final int year;
  final MangaStatus status;
  final String genre;
  final double rating;

  bool read;
  bool favorite;

  String get statusLabel =>
      status == MangaStatus.ongoing ? 'U tijeku' : 'Završena';
}
