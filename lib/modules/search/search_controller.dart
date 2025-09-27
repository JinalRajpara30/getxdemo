import 'package:get/get.dart';

import '../../data/models/user_model.dart';
import '../../services/githb_api_service.dart';
import '../../utils/debouncer.dart';

class SearchController extends GetxController {
  final GithubApiService _api = Get.find<GithubApiService>();

  final query = ''.obs;
  final users = <UserModel>[].obs;
  final isLoading = false.obs;
  final isLoadingMore = false.obs;
  final error = RxnString();
  final hasMore = true.obs;
  final page = 1.obs;

  late final Debouncer _debouncer;

  @override
  void onInit() {
    super.onInit();
    _debouncer = Debouncer(delay: const Duration(milliseconds: 400));
  }

  void onQueryChanged(String value) {
    query.value = value.trim();
    _debouncer.run(() {
      _search(reset: true);
    });
  }

  Future<void> retry() async {
    await _search(reset: page.value == 1);
  }

  Future<void> loadMore() async {
    if (isLoadingMore.value || !hasMore.value || query.value.isEmpty) return;
    isLoadingMore.value = true;
    try {
      final nextPage = page.value + 1;
      final res = await _api.searchUsers(query.value, page: nextPage, perPage: 30);
      users.addAll(res.items);
      page.value = nextPage;
      hasMore.value = users.length < res.totalCount;
    } catch (e) {
      error.value = e.toString();
    } finally {
      isLoadingMore.value = false;
    }
  }

  Future<void> _search({bool reset = false}) async {
    if (query.value.isEmpty) {
      users.clear();
      error.value = null;
      hasMore.value = true;
      page.value = 1;
      return;
    }
    if (isLoading.value) return;
    isLoading.value = true;
    error.value = null;
    try {
      final res = await _api.searchUsers(query.value, page: 1, perPage: 30);
      users.assignAll(res.items);
      page.value = 1;
      hasMore.value = users.length < res.totalCount;
    } catch (e) {
      error.value = e.toString();
      users.clear();
    } finally {
      isLoading.value = false;
    }
  }
}


