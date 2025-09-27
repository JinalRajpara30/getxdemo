import 'package:get/get.dart';

import '../services/githb_api_service.dart';

class AppBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<GithubApiService>(GithubApiService(), permanent: true);
  }
}


