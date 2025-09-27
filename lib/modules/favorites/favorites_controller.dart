import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class FavoritesController extends GetxController {
  static const _usersKey = 'fav_users';
  static const _reposKey = 'fav_repos';

  final box = GetStorage();
  final favoriteUsers = <String>{}.obs; 
  final favoriteRepos = <String>{}.obs; 

  @override
  void onInit() {
    super.onInit();
    final users = box.read<List>(_usersKey)?.cast<String>() ?? <String>[];
    final repos = box.read<List>(_reposKey)?.cast<String>() ?? <String>[];
    favoriteUsers.value = users.toSet();
    favoriteRepos.value = repos.toSet();
  }

  void toggleUser(String login) {
    if (favoriteUsers.contains(login)) {
      favoriteUsers.remove(login);
    } else {
      favoriteUsers.add(login);
    }
    box.write(_usersKey, favoriteUsers.toList());
  }

  void toggleRepo(String ownerAndName) {
    if (favoriteRepos.contains(ownerAndName)) {
      favoriteRepos.remove(ownerAndName);
    } else {
      favoriteRepos.add(ownerAndName);
    }
    box.write(_reposKey, favoriteRepos.toList());
  }
}


