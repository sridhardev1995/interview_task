import 'package:dio/dio.dart';
import 'package:hive/hive.dart';
import '../model/post_model.dart';

class PostsRepository {
  final Dio _dio = Dio(
    BaseOptions(
      headers: {"Accept": "application/json"},
      validateStatus: (status) => status != null && status < 500,
    ),
  );

  final String url = "https://jsonplaceholder.typicode.com/posts";
  final box = Hive.box('postsBox');

  void saveCache(List<PostModel> posts) {
    final list = posts.map((e) => e.toJson()).toList();
    box.put("posts", list);
    print("💾 Cache saved: ${list.length} items");
  }

  List<PostModel> loadCache() {
    final cached = box.get("posts", defaultValue: []);
    try {
      return (cached as List)
          .map((e) => PostModel.fromJson(Map<String, dynamic>.from(e)))
          .toList();
    } catch (e) {
      print("Error loading cache: $e");
      return [];
    }
  }

  // Future<List<PostModel>> getPosts() async {
  //   print("🌐 API call → $url");

  //   try {
  //     final response = await _dio.get(url);

  //     if (response.statusCode == 200 && response.data is List) {
  //       final posts = (response.data as List)
  //           .map((e) => PostModel.fromJson(e))
  //           .toList();

  //       saveCache(posts);
  //       return posts;
  //     }

  //     print("⚠️ API returned unexpected status: ${response.statusCode}");
  //     return loadCache(); // fallback
  //   } catch (e) {
  //     print("❌ API ERROR: $e");
  //     return loadCache(); // fallback offline mode
  //   }
  // }

  Future<List<PostModel>> getPosts({int start = 0, int limit = 10}) async {
    final url =
        'https://jsonplaceholder.typicode.com/posts?_start=$start&_limit=$limit';
    print("🌐 API call → $url");

    try {
      final response = await _dio.get(url);

      if (response.statusCode == 200 && response.data is List) {
        final posts = (response.data as List)
            .map((e) => PostModel.fromJson(e))
            .toList();

        if (start == 0) {
          saveCache(posts); // Save only first page for cache
        }
        return posts;
      }

      print("⚠️ API returned unexpected status: ${response.statusCode}");
      return loadCache(); // fallback
    } catch (e) {
      print("❌ API ERROR: $e");
      return loadCache(); // fallback offline mode
    }
  }
}
