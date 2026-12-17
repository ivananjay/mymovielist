// Konstanta tema, daftar genre, format tanggal, dan helper notifikasi.

import 'package:flutter/material.dart';
import 'package:get/get.dart';

const Color warnaUtama = Color(0xFF4F46E5);
const Color warnaKedua = Color(0xFF9333EA);

const List<String> daftarGenre = [
  'Action',
  'Drama',
  'Comedy',
  'Horror',
  'Sci-Fi',
];

/// Warna khas tiap genre (dipakai chip genre).
Color warnaGenre(String genre) {
  switch (genre) {
    case 'Action':
      return Colors.red.shade600;
    case 'Drama':
      return Colors.blue.shade600;
    case 'Comedy':
      return Colors.orange.shade700;
    case 'Horror':
      return Colors.deepPurple.shade600;
    case 'Sci-Fi':
      return Colors.teal.shade600;
    default:
      return Colors.grey.shade600;
  }
}

const List<String> _namaBulan = [
  'Januari',
  'Februari',
  'Maret',
  'April',
  'Mei',
  'Juni',
  'Juli',
  'Agustus',
  'September',
  'Oktober',
  'November',
  'Desember',
];

String formatTanggal(DateTime tanggal) {
  return '${tanggal.day} ${_namaBulan[tanggal.month - 1]} ${tanggal.year}';
}

/// Notifikasi Get.snackbar seragam di seluruh aplikasi.
void tampilNotifikasi({
  required String judul,
  required String pesan,
  required Color warna,
  IconData ikon = Icons.info_outline,
}) {
  Get.snackbar(
    judul,
    pesan,
    backgroundColor: warna,
    colorText: Colors.white,
    icon: Icon(ikon, color: Colors.white),
    snackPosition: SnackPosition.TOP,
    margin: const EdgeInsets.all(12),
    duration: const Duration(seconds: 3),
  );
}
