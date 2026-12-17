// Halaman Detail film: poster, judul, genre, rating, tanggal, catatan.

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/film_controller.dart';
import '../utils/helper.dart';
import '../widgets/bintang_rating.dart';
import '../widgets/chip_filter.dart';
import '../widgets/poster_film.dart';
import 'kamera_page.dart';

class FilmDetailPage extends StatelessWidget {
  const FilmDetailPage({super.key, required this.filmId});

  final String filmId;

  @override
  Widget build(BuildContext context) {
    final c = Get.find<FilmController>();

    return Obx(() {
      final film = c.cariFilm(filmId);
      if (film == null) {
        return Scaffold(
          appBar: AppBar(title: const Text('Detail Film')),
          body: const Center(child: Text('Film tidak ditemukan')),
        );
      }

      return Scaffold(
        appBar: AppBar(title: const Text('Detail Film')),
        floatingActionButton: FloatingActionButton.extended(
          heroTag: null,
          onPressed: () => Get.to(() => KameraFilmPage(filmId: film.id)),
          icon: const Icon(Icons.camera_alt),
          label: const Text('Foto Poster'),
        ),
        body: ListView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 96),
          children: [
            Center(
              child: PosterFilm(
                path: film.posterPath,
                width: 180,
                height: 260,
                radius: 16,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              film.judul,
              textAlign: TextAlign.center,
              style: Theme.of(context)
                  .textTheme
                  .headlineMedium
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Center(child: ChipGenre(genre: film.genre)),
            const SizedBox(height: 8),
            Center(child: BintangRating(rating: film.rating, ukuran: 28)),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.calendar_month, size: 18),
                const SizedBox(width: 6),
                Text('Ditonton ${formatTanggal(film.tglTonton)}'),
              ],
            ),
            const SizedBox(height: 16),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Catatan',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      film.catatan.isEmpty
                          ? 'Tidak ada catatan.'
                          : film.catatan,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      );
    });
  }
}
