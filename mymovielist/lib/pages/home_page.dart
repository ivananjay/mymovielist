// HomePage: Bottom Navigation 3 tab. IndexedStack menjaga state antar tab.

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/film_controller.dart';
import 'beranda_page.dart';
import 'film_list_page.dart';
import 'profil_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.find<FilmController>();

    return Obx(
      () => Scaffold(
        body: IndexedStack(
          index: c.tabAktif.value,
          children: const [BerandaPage(), FilmListPage(), ProfilPage()],
        ),
        bottomNavigationBar: NavigationBar(
          selectedIndex: c.tabAktif.value,
          onDestinationSelected: (index) => c.tabAktif.value = index,
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home),
              label: 'Beranda',
            ),
            NavigationDestination(
              icon: Icon(Icons.movie_outlined),
              selectedIcon: Icon(Icons.movie),
              label: 'Daftar Film',
            ),
            NavigationDestination(
              icon: Icon(Icons.person_outline),
              selectedIcon: Icon(Icons.person),
              label: 'Profil',
            ),
          ],
        ),
      ),
    );
  }
}
