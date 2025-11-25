import 'package:get/get.dart';

import '../logic/posts_controller.dart';
import '../data/repository/posts_repository.dart';

class PostBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PostsRepository>(() => PostsRepository(), fenix: true);

    Get.lazyPut<PostsController>(
      () => PostsController(Get.find<PostsRepository>()),
      fenix: true,
    );
  }
}
