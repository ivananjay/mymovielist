// FilmController: pusat state aplikasi (GetX). Semua data film lewat sini.

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../models/film.dart';

class FilmController extends GetxController {
  var daftarFilm = <Film>[].obs;
  var filterGenre = ''.obs;
  var kataCari = ''.obs;
  var tabAktif = 0.obs;
  var modeGelap = false.obs;

  // Data profil
  var nama = ''.obs;
  var nim = ''.obs;
  var kelas = ''.obs;
  var email = ''.obs;

  /// Film yang tampil di tab Daftar: sudah difilter genre + kata cari.
  List<Film> get filmTampil {
    final kata = kataCari.value.trim().toLowerCase();
    final hasil = daftarFilm.where((film) {
      final cocokGenre =
          filterGenre.value.isEmpty || film.genre == filterGenre.value;
      final cocokJudul =
          kata.isEmpty || film.judul.toLowerCase().contains(kata);
      return cocokGenre && cocokJudul;
    }).toList();
    hasil.sort((a, b) => b.tglTonton.compareTo(a.tglTonton));
    return hasil;
  }

  /// Maksimal 3 film dengan tanggal tonton terbaru.
  List<Film> get filmTerbaru {
    final urut = daftarFilm.toList()
      ..sort((a, b) => b.tglTonton.compareTo(a.tglTonton));
    return urut.take(3).toList();
  }

  Film? cariFilm(String id) {
    return daftarFilm.firstWhereOrNull((film) => film.id == id);
  }

  void tambahFilm(Film film) {
    daftarFilm.add(film);
  }

  void updateFilm(Film film) {
    final index = daftarFilm.indexWhere((f) => f.id == film.id);
    if (index != -1) {
      daftarFilm[index] = film;
    }
  }

  void hapusFilm(String id) {
    daftarFilm.removeWhere((film) => film.id == id);
  }

  void setPosterPath(String id, String path) {
    final index = daftarFilm.indexWhere((film) => film.id == id);
    if (index != -1) {
      daftarFilm[index] = daftarFilm[index].copyWith(posterPath: path);
    }
  }

  /// Tap chip yang sama sekali lagi = hapus filter.
  void gantiFilter(String genre) {
    filterGenre.value = filterGenre.value == genre ? '' : genre;
  }

  void simpanProfil({
    required String namaBaru,
    required String nimBaru,
    required String kelasBaru,
    required String emailBaru,
  }) {
    nama.value = namaBaru;
    nim.value = nimBaru;
    kelas.value = kelasBaru;
    email.value = emailBaru;
  }

  void gantiTema(bool gelap) {
    modeGelap.value = gelap;
    Get.changeThemeMode(gelap ? ThemeMode.dark : ThemeMode.light);
  }
}
