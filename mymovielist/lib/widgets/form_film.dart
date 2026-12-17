// Widget reusable: form film (dipakai Dialog Tambah dan halaman Edit).
// State form disimpan di Rx lokal, bukan setState.

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../models/film.dart';
import '../utils/helper.dart';

class FormFilm extends StatefulWidget {
  const FormFilm({
    super.key,
    this.film,
    required this.labelSubmit,
    required this.onSubmit,
    required this.onBatal,
  });

  /// Jika diisi, form ter-prefill (mode edit).
  final Film? film;
  final String labelSubmit;
  final void Function(Film film) onSubmit;
  final VoidCallback onBatal;

  @override
  State<FormFilm> createState() => _FormFilmState();
}

class _FormFilmState extends State<FormFilm> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _judulCtrl;
  late final TextEditingController _catatanCtrl;
  late final RxString _genre;
  late final RxDouble _rating;
  late final Rx<DateTime> _tanggal;

  @override
  void initState() {
    super.initState();
    final film = widget.film;
    _judulCtrl = TextEditingController(text: film?.judul ?? '');
    _catatanCtrl = TextEditingController(text: film?.catatan ?? '');
    _genre = (film?.genre ?? daftarGenre.first).obs;
    _rating = (film?.rating ?? 5.0).obs;
    _tanggal = (film?.tglTonton ?? DateTime.now()).obs;
  }

  @override
  void dispose() {
    _judulCtrl.dispose();
    _catatanCtrl.dispose();
    super.dispose();
  }

  Future<void> _pilihTanggal() async {
    final hasil = await showDatePicker(
      context: context,
      initialDate: _tanggal.value,
      firstDate: DateTime(1990),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (hasil != null) {
      _tanggal.value = hasil;
    }
  }

  void _kirim() {
    if (!_formKey.currentState!.validate()) {
      tampilNotifikasi(
        judul: 'Validasi Gagal',
        pesan: 'Judul wajib diisi minimal 2 karakter',
        warna: Colors.red.shade700,
        ikon: Icons.error_outline,
      );
      return;
    }
    widget.onSubmit(
      Film(
        id: widget.film?.id ?? DateTime.now().microsecondsSinceEpoch.toString(),
        judul: _judulCtrl.text.trim(),
        genre: _genre.value,
        rating: _rating.value,
        tglTonton: _tanggal.value,
        catatan: _catatanCtrl.text.trim(),
        posterPath: widget.film?.posterPath,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextFormField(
            controller: _judulCtrl,
            textInputAction: TextInputAction.next,
            decoration: const InputDecoration(
              labelText: 'Judul',
              prefixIcon: Icon(Icons.movie),
              border: OutlineInputBorder(),
            ),
            validator: (nilai) {
              if (nilai == null || nilai.trim().length < 2) {
                return 'Judul wajib diisi minimal 2 karakter';
              }
              return null;
            },
          ),
          const SizedBox(height: 12),
          TextFormField(
            controller: _catatanCtrl,
            maxLines: 3,
            decoration: const InputDecoration(
              labelText: 'Catatan',
              prefixIcon: Icon(Icons.notes),
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 12),
          Obx(
            () => InputDecorator(
              decoration: const InputDecoration(
                labelText: 'Genre',
                prefixIcon: Icon(Icons.category),
                border: OutlineInputBorder(),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  isExpanded: true,
                  isDense: true,
                  value: _genre.value,
                  items: daftarGenre
                      .map((g) => DropdownMenuItem(value: g, child: Text(g)))
                      .toList(),
                  onChanged: (nilai) {
                    if (nilai != null) {
                      _genre.value = nilai;
                    }
                  },
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Obx(
            () => Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Rating: ${_rating.value.toStringAsFixed(1)} / 10'),
                Slider(
                  value: _rating.value,
                  min: 0,
                  max: 10,
                  divisions: 20,
                  label: _rating.value.toStringAsFixed(1),
                  onChanged: (nilai) => _rating.value = nilai,
                ),
              ],
            ),
          ),
          Obx(
            () => OutlinedButton.icon(
              onPressed: _pilihTanggal,
              icon: const Icon(Icons.calendar_month),
              label: Text('Ditonton: ${formatTanggal(_tanggal.value)}'),
            ),
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              TextButton(onPressed: widget.onBatal, child: const Text('BATAL')),
              const SizedBox(width: 8),
              FilledButton(
                onPressed: _kirim,
                child: Text(widget.labelSubmit),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
