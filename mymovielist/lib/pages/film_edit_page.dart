// Halaman Edit film: form ter-prefill, tombol BATAL dan PERBARUI.

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/film_controller.dart';
import '../models/film.dart';
import '../utils/helper.dart';
import '../widgets/form_film.dart';

class FilmEditPage extends StatelessWidget {
  const FilmEditPage({super.key, required this.film});

  final Film film;

  @override
  Widget build(BuildContext context) {
    final c = Get.find<FilmController>();

    return Scaffold(
      appBar: AppBar(title: const Text('Edit Film')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: FormFilm(
          film: film,
          labelSubmit: 'PERBARUI',
          onSubmit: (hasil) {
            c.updateFilm(hasil);
            Get.back();
            tampilNotifikasi(
              judul: 'Diperbarui',
              pesan: 'Film "${hasil.judul}" berhasil diperbarui',
              warna: Colors.blue.shade700,
              ikon: Icons.edit,
            );
          },
          onBatal: () => Get.back(),
        ),
      ),
    );
  }
}
