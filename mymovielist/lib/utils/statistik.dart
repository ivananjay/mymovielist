// Fungsi statistik murni (tanpa UI) untuk daftar film.

import '../models/film.dart';

/// Rata-rata rating, dibulatkan 2 desimal. List kosong -> 0.0.
double hitungRataRating(List<Film> films) {
  if (films.isEmpty) return 0.0;
  double total = 0;
  for (final film in films) {
    total += film.rating;
  }
  return double.parse((total / films.length).toStringAsFixed(2));
}

/// Genre yang paling banyak muncul. List kosong -> "Belum ada".
String genreTerbanyak(List<Film> films) {
  if (films.isEmpty) return 'Belum ada';

  final Map<String, int> hitung = {};
  for (final film in films) {
    hitung[film.genre] = (hitung[film.genre] ?? 0) + 1;
  }

  String teratas = '';
  int jumlahTertinggi = 0;
  hitung.forEach((genre, jumlah) {
    if (jumlah > jumlahTertinggi) {
      jumlahTertinggi = jumlah;
      teratas = genre;
    }
  });
  return teratas;
}

/// Film dengan rating >= [minRating], diurutkan dari rating tertinggi.
List<Film> filterFavorit(List<Film> films, double minRating) {
  final hasil = films.where((film) => film.rating >= minRating).toList();
  hasil.sort((a, b) => b.rating.compareTo(a.rating));
  return hasil;
}
