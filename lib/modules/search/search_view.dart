import 'package:flutter/material.dart' hide SearchController;
import 'package:url_launcher/url_launcher.dart';
import 'package:get/get.dart';

import 'search_controller.dart';
import '../favorites/favorites_controller.dart';

class SearchView extends GetView<SearchController> {
  const SearchView({super.key});

  @override
  Widget build(BuildContext context) {
    final fav = Get.find<FavoritesController>();
    return Scaffold(
      appBar: AppBar(title: const Text('GitHub Finder')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              decoration: const InputDecoration(
                hintText: 'Search users...',
                border: OutlineInputBorder(),
              ),
              onChanged: controller.onQueryChanged,
            ),
          ),
          Expanded(
            child: Obx(() {
              if (controller.isLoading.value) {
                return const Center(child: CircularProgressIndicator());
              }
              if (controller.error.value != null) {
                return Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(controller.error.value!),
                      const SizedBox(height: 8),
                      ElevatedButton(
                        onPressed: controller.retry,
                        child: const Text('Retry'),
                      ),
                    ],
                  ),
                );
              }
              if (controller.users.isEmpty) {
                return const Center(child: Text('No results'));
              }
              return NotificationListener<ScrollNotification>(
                onNotification: (notification) {
                  if (notification.metrics.pixels >=
                          notification.metrics.maxScrollExtent - 200 &&
                      controller.hasMore.value &&
                      !controller.isLoadingMore.value) {
                    controller.loadMore();
                  }
                  return false;
                },
                child: ListView.separated(
                  itemCount: controller.users.length + (controller.hasMore.value ? 1 : 0),
                  separatorBuilder: (_, __) => const Divider(height: 1),
                  itemBuilder: (context, index) {
                    if (index >= controller.users.length) {
                      return const Padding(
                        padding: EdgeInsets.symmetric(vertical: 16),
                        child: Center(child: CircularProgressIndicator()),
                      );
                    }
                    final user = controller.users[index];
                    return ListTile(
                      leading: CircleAvatar(backgroundImage: NetworkImage(user.avatarUrl)),
                      title: Text(user.login),
                      subtitle: Text(user.htmlUrl),
                      trailing: Obx(() => IconButton(
                            icon: Icon(
                              fav.favoriteUsers.contains(user.login)
                                  ? Icons.favorite
                                  : Icons.favorite_border,
                              color: Colors.red,
                            ),
                            onPressed: () => fav.toggleUser(user.login),
                          )),
                      onTap: () => Get.toNamed('/profile', arguments: user.login),
                      onLongPress: () async {
                        final uri = Uri.parse(user.htmlUrl);
                        if (await canLaunchUrl(uri)) {
                          await launchUrl(uri, mode: LaunchMode.externalApplication);
                        }
                      },
                    );
                  },
                ),
              );
            }),
          ),
        ],
      ),
    );
  }
}


