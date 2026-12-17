// Tab Beranda: header gradient + kartu statistik (Stack) + film terbaru.

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/film_controller.dart';
import '../utils/helper.dart';
import '../utils/statistik.dart';
import '../widgets/kartu_film.dart';
import 'film_detail_page.dart';

class BerandaPage extends StatelessWidget {
  const BerandaPage({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.find<FilmController>();

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _headerStatistik(context, c),
            const Padding(
              padding: EdgeInsets.fromLTRB(16, 8, 16, 12),
              child: Text(
                'Film Terbaru',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
            _filmTerbaru(c),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  /// Stack: header gradient di belakang, Card statistik menumpuk di depan.
  Widget _headerStatistik(BuildContext context, FilmController c) {
    return SizedBox(
      height: 290,
      child: Stack(
        children: [
          Container(
            height: 220,
            width: double.infinity,
            padding: EdgeInsets.fromLTRB(
              20,
              MediaQuery.of(context).padding.top + 16,
              20,
              0,
            ),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [warnaUtama, warnaKedua],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(32)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Obx(
                  () => Text(
                    'Halo, ${c.nama.value.isEmpty ? 'Movie Lover' : c.nama.value}!',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Catatan film pribadimu',
                  style: TextStyle(color: Colors.white70),
                ),
              ],
            ),
          ),
          Positioned(
            left: 16,
            right: 16,
            top: 150,
            child: Card(
              elevation: 6,
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
                child: Obx(() {
                  final films = c.daftarFilm.toList();
                  return Row(
                    children: [
                      Expanded(
                        child: _itemStatistik(
                          Icons.movie,
                          'Total Film',
                          '${films.length}',
                        ),
                      ),
                      Expanded(
                        child: _itemStatistik(
                          Icons.star,
                          'Rata Rating',
                          hitungRataRating(films).toStringAsFixed(2),
                        ),
                      ),
                      Expanded(
                        child: _itemStatistik(
                          Icons.category,
                          'Genre Top',
                          genreTerbanyak(films),
                        ),
                      ),
                    ],
                  );
                }),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _itemStatistik(IconData ikon, String label, String nilai) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(ikon, color: warnaUtama),
        const SizedBox(height: 4),
        FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            nilai,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ),
        Text(label, style: const TextStyle(fontSize: 12)),
      ],
    );
  }

  Widget _filmTerbaru(FilmController c) {
    return Obx(() {
      final terbaru = c.filmTerbaru;
      if (terbaru.isEmpty) {
        return const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Card(
            child: ListTile(
              leading: Icon(Icons.local_movies_outlined, size: 40),
              title: Text('Belum ada film'),
              subtitle: Text('Tambahkan film di tab Daftar Film.'),
            ),
          ),
        );
      }
      return SizedBox(
        height: 190,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          itemCount: terbaru.length,
          separatorBuilder: (context, index) => const SizedBox(width: 12),
          itemBuilder: (context, index) {
            final film = terbaru[index];
            return KartuFilmMini(
              film: film,
              onTap: () => Get.to(() => FilmDetailPage(filmId: film.id)),
            );
          },
        ),
      );
    });
  }
}
