// Unit test untuk fungsi statistik (Modul 3).

import 'package:flutter_test/flutter_test.dart';
import 'package:mymovielist/models/film.dart';
import 'package:mymovielist/utils/statistik.dart';

Film buatFilm(String id, String genre, double rating) {
  return Film(
    id: id,
    judul: 'Film $id',
    genre: genre,
    rating: rating,
    tglTonton: DateTime(2026, 1, 1),
    catatan: '',
  );
}

void main() {
  group('hitungRataRating', () {
    test('list kosong menghasilkan 0.0', () {
      expect(hitungRataRating([]), 0.0);
    });

    test('rata-rata beberapa film', () {
      final films = [buatFilm('1', 'Drama', 8.0), buatFilm('2', 'Drama', 6.0)];
      expect(hitungRataRating(films), 7.0);
    });

    test('dibulatkan 2 desimal', () {
      final films = [
        buatFilm('1', 'Action', 8.0),
        buatFilm('2', 'Action', 7.0),
        buatFilm('3', 'Action', 7.0),
      ];
      expect(hitungRataRating(films), 7.33);
    });
  });

  group('genreTerbanyak', () {
    test('list kosong menghasilkan "Belum ada"', () {
      expect(genreTerbanyak([]), 'Belum ada');
    });

    test('mengembalikan genre yang paling sering muncul', () {
      final films = [
        buatFilm('1', 'Drama', 7.0),
        buatFilm('2', 'Horror', 6.0),
        buatFilm('3', 'Horror', 8.0),
      ];
      expect(genreTerbanyak(films), 'Horror');
    });
  });

  group('filterFavorit', () {
    test('rating sama dengan batas ikut disertakan dan urut menurun', () {
      final films = [
        buatFilm('1', 'Drama', 6.0),
        buatFilm('2', 'Action', 9.0),
        buatFilm('3', 'Comedy', 7.5),
      ];
      final hasil = filterFavorit(films, 7.5);
      expect(hasil.map((f) => f.id).toList(), ['2', '3']);
    });

    test('tidak ada yang memenuhi menghasilkan list kosong', () {
      final films = [buatFilm('1', 'Drama', 5.0)];
      expect(filterFavorit(films, 8.0), isEmpty);
    });
  });
}
