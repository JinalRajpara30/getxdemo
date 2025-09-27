import 'package:get/get.dart';

import '../favorites/favorites_controller.dart';
import '../search/search_controller.dart';

class TabsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => FavoritesController(), fenix: true);
    Get.lazyPut(() => SearchController(), fenix: true);
  }
}


