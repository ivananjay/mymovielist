// Tab Profil: form biodata 4 TextField + tombol Simpan + toggle dark mode.

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/film_controller.dart';
import '../utils/helper.dart';

class ProfilPage extends StatefulWidget {
  const ProfilPage({super.key});

  @override
  State<ProfilPage> createState() => _ProfilPageState();
}

class _ProfilPageState extends State<ProfilPage> {
  final c = Get.find<FilmController>();
  late final TextEditingController _namaCtrl;
  late final TextEditingController _nimCtrl;
  late final TextEditingController _kelasCtrl;
  late final TextEditingController _emailCtrl;

  @override
  void initState() {
    super.initState();
    _namaCtrl = TextEditingController(text: c.nama.value);
    _nimCtrl = TextEditingController(text: c.nim.value);
    _kelasCtrl = TextEditingController(text: c.kelas.value);
    _emailCtrl = TextEditingController(text: c.email.value);
  }

  @override
  void dispose() {
    _namaCtrl.dispose();
    _nimCtrl.dispose();
    _kelasCtrl.dispose();
    _emailCtrl.dispose();
    super.dispose();
  }

  void _simpan() {
    if (_namaCtrl.text.trim().isEmpty || _nimCtrl.text.trim().isEmpty) {
      tampilNotifikasi(
        judul: 'Validasi Gagal',
        pesan: 'Nama dan NIM wajib diisi',
        warna: Colors.red.shade700,
        ikon: Icons.error_outline,
      );
      return;
    }
    c.simpanProfil(
      namaBaru: _namaCtrl.text.trim(),
      nimBaru: _nimCtrl.text.trim(),
      kelasBaru: _kelasCtrl.text.trim(),
      emailBaru: _emailCtrl.text.trim(),
    );
    tampilNotifikasi(
      judul: 'Profil Tersimpan',
      pesan: 'Biodata berhasil disimpan',
      warna: Colors.indigo.shade600,
      ikon: Icons.person_pin,
    );
  }

  Widget _kolom(
    TextEditingController ctrl,
    String label,
    IconData ikon, {
    TextInputType tipe = TextInputType.text,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: TextField(
        controller: ctrl,
        keyboardType: tipe,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(ikon),
          border: const OutlineInputBorder(),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profil')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Center(
              child: CircleAvatar(
                radius: 44,
                backgroundColor: warnaUtama,
                child: Icon(Icons.person, size: 52, color: Colors.white),
              ),
            ),
            const SizedBox(height: 24),
            _kolom(_namaCtrl, 'Nama Lengkap', Icons.person),
            _kolom(_nimCtrl, 'NIM', Icons.badge, tipe: TextInputType.number),
            _kolom(_kelasCtrl, 'Kelas', Icons.class_),
            _kolom(
              _emailCtrl,
              'Email',
              Icons.email,
              tipe: TextInputType.emailAddress,
            ),
            FilledButton.icon(
              onPressed: _simpan,
              icon: const Icon(Icons.save),
              label: const Text('Simpan'),
            ),
            const Divider(height: 32),
            Obx(
              () => SwitchListTile(
                value: c.modeGelap.value,
                onChanged: c.gantiTema,
                secondary: const Icon(Icons.dark_mode),
                title: const Text('Mode Gelap'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
