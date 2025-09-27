import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../favorites/favorites_view.dart';
import '../favorites/favorites_controller.dart';
import '../search/search_view.dart';

class TabsView extends StatefulWidget {
  const TabsView({super.key});

  @override
  State<TabsView> createState() => _TabsViewState();
}

class _TabsViewState extends State<TabsView> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _index,
        children: const [
          SearchView(),
          FavoritesView(),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (i) => setState(() => _index = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.search), label: 'Search'),
          NavigationDestination(icon: _FavIcon(), label: 'Favorites'),
        ],
      ),
    );
  }
}

class _FavIcon extends StatelessWidget {
  const _FavIcon();

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        const Icon(Icons.favorite),
        Positioned(
          right: -6,
          top: -4,
          child: GetX<FavoritesController>(builder: (controller) {
            final count = controller.favoriteUsers.length + controller.favoriteRepos.length;
            if (count == 0) return const SizedBox.shrink();
            return Container(
              padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
              decoration: BoxDecoration(
                color: Colors.red,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text('$count', style: const TextStyle(color: Colors.white, fontSize: 10)),
            );
          }),
        ),
      ],
    );
  }
}


