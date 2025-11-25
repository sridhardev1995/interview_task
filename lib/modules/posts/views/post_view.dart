// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:hive/hive.dart';
// import 'package:interview_task/utils/common_text_widgets.dart';
// import '../logic/posts_controller.dart';


// class DashboardView extends GetView<PostsController> {
//   final String mockUserName = "John Doe";
//   final CommonTextWidgets commonText = CommonTextWidgets();

//   DashboardView({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);

//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Dashboard"),
//         actions: [
//           IconButton(
//             icon: Icon(Get.isDarkMode ? Icons.light_mode : Icons.dark_mode),
//             tooltip: Get.isDarkMode ? "Switch to Light Mode" : "Switch to Dark Mode",
//             onPressed: () {
//               Get.changeThemeMode(Get.isDarkMode ? ThemeMode.light : ThemeMode.dark);
//             },
//           ),
//           IconButton(
//             onPressed: () {
//               Hive.box('authBox').clear();
//               Get.offAllNamed('/login');
//             },
//             icon: const Icon(Icons.logout),
//             tooltip: "Logout",
//           ),
//         ],
//       ),
//       body: Obx(() {
//         if (controller.isLoading.value) {
//           return const Center(child: CircularProgressIndicator());
//         }

//         return RefreshIndicator(
//           onRefresh: controller.refreshPosts,
//           child: ListView(
//             padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
//             children: [
//               commonText.textInter(
//                 text: "Hello, $mockUserName!",
//                 size: 24,
//                 color: theme.textTheme.headlineSmall?.color ?? Colors.black,
//                 fontWeight: FontWeight.bold,
//               ),
//               const SizedBox(height: 24),

//               // Menu cards row
//               SizedBox(
//                 height: 120,
//                 child: ListView(
//                   scrollDirection: Axis.horizontal,
//                   children: [
//                     _buildMenuCard(
//                       context,
//                       icon: Icons.article_outlined,
//                       label: "Posts",
//                       onTap: () => Get.toNamed('/dashboard'), 
//                     ),
//                     _buildMenuCard(
//                       context,
//                       icon: Icons.person_outline,
//                       label: "Profile",
//                       onTap: () => Get.snackbar("Profile", "Profile tapped"),
//                     ),
//                     _buildMenuCard(
//                       context,
//                       icon: Icons.settings_outlined,
//                       label: "Settings",
//                       onTap: () => Get.snackbar("Settings", "Settings tapped"),
//                     ),
//                   ],
//                 ),
//               ),

//               const SizedBox(height: 32),

//               // Offline banner
//               if (controller.isOffline.value)
//                 Container(
//                   width: double.infinity,
//                   padding: const EdgeInsets.all(12),
//                   margin: const EdgeInsets.only(bottom: 16),
//                   decoration: BoxDecoration(
//                     color: Colors.orange.shade200,
//                     borderRadius: BorderRadius.circular(8),
//                   ),
//                   child: const Text(
//                     "You are offline. Showing cached data.",
//                     textAlign: TextAlign.center,
//                     style: TextStyle(fontWeight: FontWeight.w600),
//                   ),
//                 ),

//               // Posts list or no posts text
//               if (controller.posts.isEmpty)
//                 Center(
//                   child: Text(
//                     "No posts found",
//                     style: theme.textTheme.bodyMedium,
//                   ),
//                 )
//               else
//                 ListView.builder(
//                   physics: const NeverScrollableScrollPhysics(),
//                   shrinkWrap: true,
//                   itemCount: controller.posts.length,
//                   itemBuilder: (context, index) {
//                     final post = controller.posts[index];
//                     return Card(
//                       margin: const EdgeInsets.symmetric(vertical: 8),
//                       elevation: 3,
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(12),
//                       ),
//                       child: Padding(
//                         padding: const EdgeInsets.all(16),
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             commonText.textInter(
//                               text: post.title,
//                               size: 18,
//                               color: theme.textTheme.titleMedium?.color ?? Colors.black,
//                               fontWeight: FontWeight.bold,
//                             ),
//                             const SizedBox(height: 6),
//                             commonText.textInter(
//                               text: post.body,
//                               size: 14,
//                               color: theme.textTheme.bodyMedium?.color ?? Colors.black87,
//                             ),
//                           ],
//                         ),
//                       ),
//                     );
//                   },
//                 ),
//             ],
//           ),
//         );
//       }),
//     );
//   }

//   Widget _buildMenuCard(
//     BuildContext context, {
//     required IconData icon,
//     required String label,
//     required VoidCallback onTap,
//   }) {
//     return Padding(
//       padding: const EdgeInsets.only(right: 16),
//       child: InkWell(
//         borderRadius: BorderRadius.circular(16),
//         onTap: onTap,
//         child: Container(
//           width: 120,
//           decoration: BoxDecoration(
//             color: Colors.white,
//             borderRadius: BorderRadius.circular(16),
//             boxShadow: [
//               BoxShadow(
//                 // ignore: deprecated_member_use
//                 color: Colors.grey.withOpacity(0.15),
//                 blurRadius: 10,
//                 offset: const Offset(0, 6),
//               ),
//             ],
//           ),
//           padding: const EdgeInsets.all(20),
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               Icon(icon, size: 36, color: Theme.of(context).primaryColor),
//               const SizedBox(height: 12),
//               commonText.textInter(
//                 text: label,
//                 size: 16,
//                 color: Theme.of(context).textTheme.titleMedium?.color ?? Colors.black,
//                 fontWeight: FontWeight.w600,
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:interview_task/utils/common_text_widgets.dart';
import '../logic/posts_controller.dart';


class PostsView extends GetView<PostsController> {
  final CommonTextWidgets commonText = CommonTextWidgets();

  PostsView({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.posts.isEmpty) {
          return Center(child: Text("No posts found", style: theme.textTheme.bodyMedium));
        }

        return RefreshIndicator(
          onRefresh: controller.refreshPosts,
          child: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: controller.posts.length,
            itemBuilder: (context, index) {
              final post = controller.posts[index];
              return Card(
                margin: const EdgeInsets.symmetric(vertical: 8),
                elevation: 3,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      commonText.textInter(
                        text: post.title,
                        size: 18,
                        color: theme.textTheme.titleMedium?.color ?? Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                      const SizedBox(height: 6),
                      commonText.textInter(
                        text: post.body,
                        size: 14,
                        color: theme.textTheme.bodyMedium?.color ?? Colors.black87,
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        );
      }),
    );
  }
}
