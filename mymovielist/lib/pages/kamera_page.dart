// KameraFilmPage: preview kamera, switch depan/belakang, capture, thumbnail,
// ModalBottomSheet, dan simpan foto sebagai poster lewat controller.

import 'dart:io';

import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/film_controller.dart';
import '../utils/helper.dart';

class KameraFilmPage extends StatefulWidget {
  const KameraFilmPage({super.key, required this.filmId});

  final String filmId;

  @override
  State<KameraFilmPage> createState() => _KameraFilmPageState();
}

class _KameraFilmPageState extends State<KameraFilmPage> {
  final c = Get.find<FilmController>();

  final Rxn<CameraController> _kamera = Rxn<CameraController>();
  final RxnString _fotoPath = RxnString();
  final RxnString _pesanError = RxnString();
  final RxBool _sibuk = false.obs;

  List<CameraDescription> _daftarKamera = [];
  CameraLensDirection _arah = CameraLensDirection.back;

  @override
  void initState() {
    super.initState();
    _siapkanKamera();
  }

  @override
  void dispose() {
    _kamera.value?.dispose();
    super.dispose();
  }

  Future<void> _siapkanKamera() async {
    try {
      _daftarKamera = await availableCameras();
      if (_daftarKamera.isEmpty) {
        _pesanError.value = 'Tidak ada kamera yang tersedia';
        return;
      }
      await _mulaiKamera(CameraLensDirection.back);
    } on CameraException catch (e) {
      _pesanError.value = 'Gagal membuka kamera: ${e.description ?? e.code}';
    }
  }

  CameraDescription? _cariKamera(CameraLensDirection arah) {
    for (final kamera in _daftarKamera) {
      if (kamera.lensDirection == arah) {
        return kamera;
      }
    }
    return null;
  }

  /// Dispose controller lama, lalu buat controller baru (tanpa restart app).
  Future<void> _mulaiKamera(CameraLensDirection arah) async {
    final deskripsi = _cariKamera(arah) ?? _daftarKamera.first;
    final lama = _kamera.value;
    _kamera.value = null;
    await lama?.dispose();

    final baru = CameraController(
      deskripsi,
      ResolutionPreset.high,
      enableAudio: false,
    );
    try {
      await baru.initialize();
      if (!mounted) {
        await baru.dispose();
        return;
      }
      _arah = deskripsi.lensDirection;
      _pesanError.value = null;
      _kamera.value = baru;
    } on CameraException catch (e) {
      await baru.dispose();
      _pesanError.value = 'Gagal membuka kamera: ${e.description ?? e.code}';
    }
  }

  Future<void> _gantiKamera() async {
    if (_sibuk.value) return;
    final tujuan = _arah == CameraLensDirection.back
        ? CameraLensDirection.front
        : CameraLensDirection.back;
    if (_cariKamera(tujuan) == null) {
      tampilNotifikasi(
        judul: 'Kamera',
        pesan: 'Kamera lain tidak tersedia di perangkat ini',
        warna: Colors.orange.shade800,
        ikon: Icons.no_photography,
      );
      return;
    }
    _sibuk.value = true;
    await _mulaiKamera(tujuan);
    _sibuk.value = false;
  }

  Future<void> _ambilFoto() async {
    final ctrl = _kamera.value;
    if (ctrl == null || !ctrl.value.isInitialized || _sibuk.value) return;
    if (ctrl.value.isTakingPicture) return;

    _sibuk.value = true;
    try {
      final foto = await ctrl.takePicture();
      _fotoPath.value = foto.path;
    } on CameraException catch (e) {
      tampilNotifikasi(
        judul: 'Gagal Mengambil Foto',
        pesan: e.description ?? e.code,
        warna: Colors.red.shade700,
        ikon: Icons.error_outline,
      );
    } finally {
      _sibuk.value = false;
    }
  }

  void _lihatFoto() {
    final path = _fotoPath.value;
    if (path == null) return;

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (sheetContext) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Flexible(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.file(File(path), fit: BoxFit.contain),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Get.back(),
                      child: const Text('Close'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: FilledButton(
                      onPressed: () => _gunakanFoto(path),
                      child: const Text('Gunakan Foto Ini'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _gunakanFoto(String path) {
    c.setPosterPath(widget.filmId, path);
    Get.back(); // tutup bottom sheet
    Get.back(); // kembali ke halaman Detail
    tampilNotifikasi(
      judul: 'Poster Diperbarui',
      pesan: 'Foto berhasil dipakai sebagai poster',
      warna: Colors.teal.shade700,
      ikon: Icons.photo,
    );
  }

  Widget _thumbnail(String path) {
    return GestureDetector(
      onTap: _lihatFoto,
      child: Container(
        width: 60,
        height: 60,
        decoration: BoxDecoration(
          border: Border.all(color: Colors.white, width: 2),
          borderRadius: BorderRadius.circular(8),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(6),
          child: Image.file(File(path), fit: BoxFit.cover),
        ),
      ),
    );
  }

  Widget _kontrol() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        IconButton.filled(
          tooltip: 'Switch Camera',
          onPressed: _gantiKamera,
          icon: const Icon(Icons.cameraswitch),
        ),
        FloatingActionButton.large(
          heroTag: null,
          tooltip: 'Capture',
          onPressed: _ambilFoto,
          child: const Icon(Icons.camera_alt, size: 36),
        ),
        const SizedBox(width: 40),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text('Kamera Film'),
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
      ),
      body: Obx(() {
        final pesan = _pesanError.value;
        final ctrl = _kamera.value;
        final foto = _fotoPath.value;

        if (pesan != null) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Text(
                pesan,
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.white),
              ),
            ),
          );
        }
        if (ctrl == null || !ctrl.value.isInitialized) {
          return const Center(child: CircularProgressIndicator());
        }

        return Stack(
          fit: StackFit.expand,
          children: [
            Center(child: CameraPreview(ctrl)),
            if (foto != null)
              Positioned(top: 12, right: 12, child: _thumbnail(foto)),
            Positioned(
              left: 0,
              right: 0,
              bottom: 24,
              child: SafeArea(child: _kontrol()),
            ),
          ],
        );
      }),
    );
  }
}
