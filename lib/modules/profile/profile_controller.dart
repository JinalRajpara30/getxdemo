import 'package:get/get.dart';

import '../../data/models/repo_model.dart';
import '../../data/models/user_model.dart';
import '../../services/githb_api_service.dart';

class ProfileController extends GetxController {
  final GithubApiService _api = Get.find<GithubApiService>();

  final username = ''.obs;
  final user = Rxn<UserModel>();
  final repos = <RepoModel>[].obs;
  final isLoadingUser = false.obs;
  final isLoadingRepos = false.obs;
  final isLoadingMore = false.obs;
  final errorUser = RxnString();
  final errorRepos = RxnString();
  final page = 1.obs;
  final hasMore = true.obs;

  @override
  void onInit() {
    super.onInit();
    username.value = Get.arguments as String? ?? '';
    _load();
  }

  Future<void> retryUser() async => _loadUser();
  Future<void> retryRepos() async => _loadRepos(reset: page.value == 1);

  Future<void> loadMore() async {
    if (isLoadingMore.value || !hasMore.value) return;
    isLoadingMore.value = true;
    try {
      final nextPage = page.value + 1;
      final items = await _api.getUserRepos(username.value, page: nextPage, perPage: 30);
      repos.addAll(items);
      page.value = nextPage;
      hasMore.value = items.isNotEmpty;
    } catch (e) {
      errorRepos.value = e.toString();
    } finally {
      isLoadingMore.value = false;
    }
  }

  Future<void> _load() async {
    await Future.wait([_loadUser(), _loadRepos(reset: true)]);
  }

  Future<void> _loadUser() async {
    isLoadingUser.value = true;
    errorUser.value = null;
    try {
      user.value = await _api.getUser(username.value);
    } catch (e) {
      errorUser.value = e.toString();
    } finally {
      isLoadingUser.value = false;
    }
  }

  Future<void> _loadRepos({required bool reset}) async {
    if (reset) {
      page.value = 1;
      repos.clear();
      hasMore.value = true;
    }
    isLoadingRepos.value = true;
    errorRepos.value = null;
    try {
      final items = await _api.getUserRepos(username.value, page: 1, perPage: 30);
      repos.assignAll(items);
      hasMore.value = items.isNotEmpty;
    } catch (e) {
      errorRepos.value = e.toString();
      repos.clear();
    } finally {
      isLoadingRepos.value = false;
    }
  }
}


