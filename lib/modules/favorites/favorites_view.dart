import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'favorites_controller.dart';

class FavoritesView extends GetView<FavoritesController> {
  const FavoritesView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Favorites')),
      body: Obx(() {
        final users = controller.favoriteUsers.toList();
        final repos = controller.favoriteRepos.toList();
        final itemCount = users.length + repos.length + 2;

        return ListView.builder(
          itemCount: itemCount,
          itemBuilder: (context, index) {
            if (index == 0) {
              return const ListTile(title: Text('Favorite Users',style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20,color: Colors.indigoAccent ),));
            } else if (index <= users.length) {
              final user = users[index - 1];
              return ListTile(title: Text(user));
            } else if (index == users.length + 1) {
              return const ListTile(title: Text('Favorite Repositories', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20,color: Colors.lightBlue )), );
            } else {
              final repo = repos[index - users.length - 2];
              return ListTile(title: Text(repo));
            }
          },
        );
      }),
    );
  }
}
