// Model data Film untuk aplikasi MyMovieList.

class Film {
  String id;
  String judul;
  String genre; // Action, Drama, Comedy, Horror, Sci-Fi
  double rating; // 0.0 - 10.0
  DateTime tglTonton;
  String catatan;
  String? posterPath;

  Film({
    required this.id,
    required this.judul,
    required this.genre,
    required this.rating,
    required this.tglTonton,
    required this.catatan,
    this.posterPath,
  });

  /// Membuat salinan film dengan sebagian field diganti.
  Film copyWith({
    String? judul,
    String? genre,
    double? rating,
    DateTime? tglTonton,
    String? catatan,
    String? posterPath,
  }) {
    return Film(
      id: id,
      judul: judul ?? this.judul,
      genre: genre ?? this.genre,
      rating: rating ?? this.rating,
      tglTonton: tglTonton ?? this.tglTonton,
      catatan: catatan ?? this.catatan,
      posterPath: posterPath ?? this.posterPath,
    );
  }
}
