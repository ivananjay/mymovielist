// Tab Daftar Film: pencarian, chip filter genre, ListView, dan FAB tambah.

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/film_controller.dart';
import '../models/film.dart';
import '../utils/helper.dart';
import '../widgets/chip_filter.dart';
import '../widgets/form_film.dart';
import '../widgets/kartu_film.dart';
import '../widgets/kosong_state.dart';
import 'film_detail_page.dart';
import 'film_edit_page.dart';

class FilmListPage extends StatefulWidget {
  const FilmListPage({super.key});

  @override
  State<FilmListPage> createState() => _FilmListPageState();
}

class _FilmListPageState extends State<FilmListPage> {
  final c = Get.find<FilmController>();
  final _cariCtrl = TextEditingController();

  @override
  void dispose() {
    _cariCtrl.dispose();
    super.dispose();
  }

  /// FAB: tampilkan Snackbar dengan action TAMBAH.
  void _tanyaTambah() {
    final messenger = ScaffoldMessenger.of(context);
    messenger.hideCurrentSnackBar();
    messenger.showSnackBar(
      SnackBar(
        content: const Text('Mau tambah film?'),
        action: SnackBarAction(label: 'TAMBAH', onPressed: _bukaFormTambah),
      ),
    );
  }

  /// Dialog Form tambah film.
  void _bukaFormTambah() {
    Get.dialog(
      Dialog(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Tambah Film',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 16),
              FormFilm(
                labelSubmit: 'SIMPAN',
                onSubmit: (film) {
                  c.tambahFilm(film);
                  Get.back();
                  tampilNotifikasi(
                    judul: 'Berhasil',
                    pesan: 'Film "${film.judul}" ditambahkan',
                    warna: Colors.green.shade700,
                    ikon: Icons.check_circle_outline,
                  );
                },
                onBatal: () => Get.back(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _konfirmasiHapus(Film film) async {
    final setuju = await Get.dialog<bool>(
      AlertDialog(
        title: const Text('Konfirmasi Hapus'),
        content: Text('Hapus film ${film.judul}?'),
        actions: [
          TextButton(
            onPressed: () => Get.back(result: false),
            child: const Text('BATAL'),
          ),
          FilledButton(
            onPressed: () => Get.back(result: true),
            child: const Text('OK'),
          ),
        ],
      ),
    );
    if (setuju == true) {
      c.hapusFilm(film.id);
      tampilNotifikasi(
        judul: 'Dihapus',
        pesan: 'Film "${film.judul}" berhasil dihapus',
        warna: Colors.orange.shade800,
        ikon: Icons.delete_outline,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Daftar Film')),
      floatingActionButton: FloatingActionButton(
        heroTag: null,
        tooltip: 'Tambah film',
        onPressed: _tanyaTambah,
        child: const Icon(Icons.add),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
            child: TextField(
              controller: _cariCtrl,
              onChanged: (teks) => c.kataCari.value = teks,
              decoration: InputDecoration(
                hintText: 'Cari judul film...',
                prefixIcon: const Icon(Icons.search),
                isDense: true,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(28),
                ),
              ),
            ),
          ),
          SizedBox(
            height: 48,
            child: Obx(
              () => ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                children: [
                  ChipFilter(
                    label: 'Semua',
                    aktif: c.filterGenre.value.isEmpty,
                    onTap: () => c.filterGenre.value = '',
                  ),
                  for (final genre in daftarGenre)
                    ChipFilter(
                      label: genre,
                      aktif: c.filterGenre.value == genre,
                      onTap: () => c.gantiFilter(genre),
                    ),
                ],
              ),
            ),
          ),
          Expanded(
            child: Obx(() {
              final hasil = c.filmTampil;
              if (hasil.isEmpty) {
                final adaFilm = c.daftarFilm.isNotEmpty;
                return KosongState(
                  ikon:
                      adaFilm ? Icons.search_off : Icons.local_movies_outlined,
                  judul: adaFilm ? 'Tidak ada hasil' : 'Belum ada film',
                  pesan: adaFilm
                      ? 'Coba ubah filter atau kata pencarian.'
                      : 'Tekan tombol + untuk menambah film pertamamu.',
                );
              }
              return ListView.builder(
                padding: const EdgeInsets.only(bottom: 88),
                itemCount: hasil.length,
                itemBuilder: (context, index) {
                  final film = hasil[index];
                  return KartuFilm(
                    film: film,
                    onTap: () => Get.to(() => FilmDetailPage(filmId: film.id)),
                    onLongPress: () => Get.to(() => FilmEditPage(film: film)),
                    onDoubleTap: () => _konfirmasiHapus(film),
                  );
                },
              );
            }),
          ),
        ],
      ),
    );
  }
}
