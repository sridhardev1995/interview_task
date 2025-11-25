import 'package:get/get.dart';
import 'package:interview_task/modules/dashboard/dashboard_menu.dart';
import 'package:interview_task/modules/posts/binding/post_binding.dart';
import 'package:interview_task/modules/profile/profile_view.dart';
import 'package:interview_task/modules/settings/settings_view.dart';
import '../modules/login/views/login_view.dart';
import '../modules/login/binding/login_binding.dart';
import '../modules/posts/views/post_view.dart';

class AppPages {
  static final pages = [
    GetPage(
      name: '/login',
      page: () => const LoginView(),
      binding: LoginBinding(),
    ),

    GetPage(
      name: '/dashboard',
      page: () => DashboardMenuView(),
      binding: PostBinding(),
    ),
    GetPage(
      name: '/post',
      page: () => PostsView(),
      binding: PostBinding(),
    ),
    GetPage(
      name: '/profile',
      page: () => ProfileView(),
      binding: PostBinding(),
    ),
    GetPage(
      name: '/settings',
      page: () => SettingsView(),
      binding: PostBinding(),
    ),
  ];
}
