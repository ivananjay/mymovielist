# MyMovieList

Aplikasi katalog film pribadi untuk mencatat film yang sudah atau mau ditonton.
Dibuat sebagai Ujian Tengah Semester (Take-Home) Pemrograman Perangkat Bergerak,
Semester Ganjil 2026/2027, Fakultas Informatika - Telkom University.

## Identitas

| | |
|---|---|
| Nama | [ISI NAMA LENGKAP] |
| NIM | [ISI NIM] |
| Kelas | [ISI KELAS] |

## Fitur Utama

- Bottom Navigation 3 tab (Beranda, Daftar Film, Profil) dengan `IndexedStack`
- Beranda: header gradient + kartu statistik (Stack), film terbaru (ListView horizontal)
- Daftar Film: chip filter genre reaktif, pencarian judul, FAB tambah film
- Dialog form tambah film (Judul, Catatan, Genre, Slider rating, DatePicker) + validasi
- Tap = Detail, Long press = Edit, Double tap = Hapus (dengan konfirmasi)
- State management GetX (`Obx`, `Get.to/back`, `Get.snackbar`)
- Kamera: preview, switch kamera depan/belakang, capture, thumbnail, bottom sheet,
  foto dipakai sebagai poster
- Bonus: mode gelap, pencarian reaktif, empty state, GitHub Actions CI

## Screenshot

![Beranda](docs/screenshots/01_beranda.png)
![Daftar](docs/screenshots/02_daftar.png)
![Form Tambah](docs/screenshots/03_form_tambah.png)
![Detail](docs/screenshots/04_detail.png)
![Kamera](docs/screenshots/05_kamera.png)

## Tech Stack

Flutter, Dart, GetX (`get`), `camera`

## Struktur Folder

```
lib/
  main.dart
  models/film.dart
  controllers/film_controller.dart
  pages/ (home, beranda, film_list, profil, film_detail, film_edit, kamera)
  utils/ (statistik.dart, helper.dart)
  widgets/ (kartu_film, chip_filter, poster_film, bintang_rating, form_film, kosong_state)
test/statistik_test.dart
```

## Cara Menjalankan

```bash
git clone https://github.com/[USERNAME]/mymovielist-[NIM].git
cd mymovielist-[NIM]
bash setup.sh        # membuat folder android + permission kamera + minSdk 21
flutter analyze
flutter test
flutter run
```

## Credit

- Dokumentasi resmi Flutter, Dart, GetX, dan package camera
- [ISI: judul + link tutorial YouTube / sumber lain yang dipakai]
