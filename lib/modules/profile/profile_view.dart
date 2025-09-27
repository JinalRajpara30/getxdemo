import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

import 'profile_controller.dart';
import '../favorites/favorites_controller.dart';

class ProfileView extends GetView<ProfileController> {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    final fav = Get.find<FavoritesController>();
    return Scaffold(
      appBar: AppBar(title: Obx(() => Text(controller.username.value))),
      body: Obx(() {
        return CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: _buildHeader(),
              ),
            ),
            SliverList.separated(
              itemCount: controller.repos.length + (controller.hasMore.value ? 1 : 0),
              itemBuilder: (context, index) {
                if (index >= controller.repos.length) {
                  controller.loadMore();
                  return const Padding(
                    padding: EdgeInsets.symmetric(vertical: 16),
                    child: Center(child: CircularProgressIndicator()),
                  );
                }
                final r = controller.repos[index];
                final ownerAndName = r.fullName;
                return ListTile(
                  title: Text(r.fullName),
                  subtitle: Text(r.description ?? ''),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.star, size: 16),
                      const SizedBox(width: 4),
                      Text('${r.stargazersCount}'),
                      const SizedBox(width: 12),
                      const Icon(Icons.call_split, size: 16),
                      const SizedBox(width: 4),
                      Text('${r.forksCount}'),
                      const SizedBox(width: 12),
                      Obx(() => IconButton(
                            icon: Icon(
                              fav.favoriteRepos.contains(ownerAndName)
                                  ? Icons.favorite
                                  : Icons.favorite_border,
                              color: Colors.red,
                            ),
                            onPressed: () => fav.toggleRepo(ownerAndName),
                          )),
                    ],
                  ),
                  onLongPress: () async {
                    final uri = Uri.parse(r.htmlUrl);
                    if (await canLaunchUrl(uri)) {
                      await launchUrl(uri, mode: LaunchMode.externalApplication);
                    }
                  },
                );
              },
              separatorBuilder: (_, __) => const Divider(height: 1),
            ),
          ],
        );
      }),
    );
  }

  Widget _buildHeader() {
    if (controller.isLoadingUser.value) {
      return const Center(child: CircularProgressIndicator());
    }
    if (controller.errorUser.value != null) {
      return Column(
        children: [
          Text(controller.errorUser.value!),
          const SizedBox(height: 8),
          ElevatedButton(onPressed: controller.retryUser, child: const Text('Retry')),
        ],
      );
    }
    final user = controller.user.value;
    if (user == null) return const SizedBox.shrink();
    return Row(
      children: [
        CircleAvatar(radius: 32, backgroundImage: NetworkImage(user.avatarUrl)),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(user.name ?? user.login, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              if (user.bio != null) Text(user.bio!),
              const SizedBox(height: 8),
              Wrap(
                spacing: 12,
                children: [
                  Text('Followers: ${user.followers ?? 0}'),
                  Text('Following: ${user.following ?? 0}'),
                  Text('Repos: ${user.publicRepos ?? 0}'),
                ],
              ),
              const SizedBox(height: 8),
              TextButton.icon(
                onPressed: () async {
                  final uri = Uri.parse(user.htmlUrl);
                  if (await canLaunchUrl(uri)) {
                    await launchUrl(uri, mode: LaunchMode.externalApplication);
                  }
                },
                icon: const Icon(Icons.open_in_new),
                label: const Text('Open in GitHub'),
              )
            ],
          ),
        ),
      ],
    );
  }
}


