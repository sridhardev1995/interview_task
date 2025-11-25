import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:get/get.dart';
import '../data/repository/posts_repository.dart';
import '../data/model/post_model.dart';

class PostsController extends GetxController {
 final PostsRepository repository;

  PostsController(this.repository);

  var posts = <PostModel>[].obs;
  var isLoading = false.obs;
  var errorMessage = "".obs;
  var isOffline = false.obs;

  @override
  void onInit() {
    fetchPosts();
    super.onInit();
  }

  // Future<void> fetchPosts() async {
  //   print('Start Api');
  //   try {
  //     isLoading.value = true;
  //     errorMessage.value = "";

  //     final connectivity = await Connectivity().checkConnectivity();

  //     // OFFLINE
  //    if (connectivity == ConnectivityResult.none) {
  //     print("📵 OFFLINE → loading cache");

  //     isOffline.value = true;
  //     posts.value = repository.loadCache();

  //     if (posts.isEmpty) {
  //       errorMessage.value = "No cached data available.";
  //     } else {
  //       errorMessage.value = "You are offline. Showing cached data.";
  //     }

  //     return; // OK but finally will still run
  //   }

  //     // ONLINE
  //     isOffline.value = false;
  //     final result = await repository.getPosts();
  //     print("Sri");
  //     posts.value = result;
  //     print(posts.value);

  //   } catch (e) {
  //     errorMessage.value = "Something went wrong!";
  //   } finally {
  //     isLoading.value = false;
  //   }
  // }


  var currentPage = 0;
final pageSize = 10;

Future<void> fetchPosts({bool isRefresh = false}) async {
  if (isRefresh) {
    currentPage = 0;
  }

  isLoading.value = true;
  errorMessage.value = "";

  final connectivity = await Connectivity().checkConnectivity();

if (connectivity == ConnectivityResult.none) {
  print("📵 OFFLINE → loading cache");
  isOffline.value = true;
  posts.value = repository.loadCache();

  if (posts.isEmpty) {
    errorMessage.value = "No cached data available.";
  } else {
    errorMessage.value = "You are offline. Showing cached data.";
  }

  return;  // Stops API call, uses cached data instead
}


  isOffline.value = false;

  try {
    final newPosts = await repository.getPosts(
      start: currentPage * pageSize,
      limit: pageSize,
    );

    if (isRefresh) {
      posts.value = newPosts;
    } else {
      posts.addAll(newPosts);
    }

    if (newPosts.isNotEmpty) currentPage++;
  } catch (e) {
    errorMessage.value = "Something went wrong!";
  } finally {
    isLoading.value = false;
  }
}


  Future<void> refreshPosts() async {
    await fetchPosts();
  }
}
