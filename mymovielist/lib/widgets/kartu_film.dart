// Widget reusable: KartuFilm (item daftar) dan KartuFilmMini (beranda).

import 'package:flutter/material.dart';

import '../models/film.dart';
import '../utils/helper.dart';
import 'bintang_rating.dart';
import 'chip_filter.dart';
import 'poster_film.dart';

/// Item ListView vertikal. Mendukung tap, long press, dan double tap.
class KartuFilm extends StatelessWidget {
  const KartuFilm({
    super.key,
    required this.film,
    this.onTap,
    this.onLongPress,
    this.onDoubleTap,
  });

  final Film film;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;
  final VoidCallback? onDoubleTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        onLongPress: onLongPress,
        onDoubleTap: onDoubleTap,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              PosterFilm(path: film.posterPath),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      film.judul,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    ChipGenre(genre: film.genre),
                    BintangRating(rating: film.rating, ukuran: 16),
                    const SizedBox(height: 4),
                    Text(
                      formatTanggal(film.tglTonton),
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Kartu kecil untuk ListView horizontal di Beranda.
class KartuFilmMini extends StatelessWidget {
  const KartuFilmMini({super.key, required this.film, this.onTap});

  final Film film;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 140,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            PosterFilm(
              path: film.posterPath,
              width: 140,
              height: 130,
              radius: 12,
            ),
            const SizedBox(height: 8),
            Text(
              film.judul,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 2),
            BintangRating(rating: film.rating, ukuran: 12),
          ],
        ),
      ),
    );
  }
}
