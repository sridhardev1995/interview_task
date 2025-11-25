import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive/hive.dart';
import 'package:interview_task/modules/posts/views/post_view.dart';
import 'package:interview_task/modules/profile/profile_view.dart';
import 'package:interview_task/modules/settings/settings_view.dart';
import 'package:interview_task/utils/common_text_widgets.dart';

class DashboardMenuView extends StatefulWidget {
  const DashboardMenuView({super.key});

  @override
  State<DashboardMenuView> createState() => _DashboardMenuViewState();
}

class _DashboardMenuViewState extends State<DashboardMenuView> {
  final CommonTextWidgets commonText = CommonTextWidgets();

  int selectedIndex = 0;

  // Mock content widgets for Posts, Profile, Settings
  Widget get _content {
    switch (selectedIndex) {
      case 0:
        return PostsView();
      case 1:
        return ProfileView();
      case 2:
        return SettingsView();
      default:
        return Container();
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: commonText.textInter(
          text: "Dashboard",
          size: 24,
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),

        actions: [
          IconButton(
            icon: Icon(Get.isDarkMode ? Icons.light_mode : Icons.dark_mode),
            tooltip: Get.isDarkMode
                ? "Switch to Light Mode"
                : "Switch to Dark Mode",
            onPressed: () {
              Get.changeThemeMode(
                Get.isDarkMode ? ThemeMode.light : ThemeMode.dark,
              );
            },
          ),
          IconButton(
            onPressed: () {
              Hive.box('authBox').clear();
              Get.offAllNamed('/login');
            },
            icon: const Icon(Icons.logout),
            tooltip: "Logout",
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            commonText.textInter(
              text: "Hello, John Doe!",
              size: 24,
              color: theme.textTheme.headlineSmall?.color ?? Colors.black,
              fontWeight: FontWeight.bold,
            ),
            const SizedBox(height: 24),

            SizedBox(
              height: 120,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  _buildMenuCard(
                    icon: Icons.article_outlined,
                    label: "Posts",
                    index: 0,
                  ),
                  _buildMenuCard(
                    icon: Icons.person_outline,
                    label: "Profile",
                    index: 1,
                  ),
                  _buildMenuCard(
                    icon: Icons.settings_outlined,
                    label: "Settings",
                    index: 2,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // The content area changes based on selected menu
            Expanded(child: _content),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuCard({
    required IconData icon,
    required String label,
    required int index,
  }) {
    final bool isSelected = selectedIndex == index;

    return Padding(
      padding: const EdgeInsets.only(right: 16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () {
          setState(() {
            selectedIndex = index;
          });
        },
        child: Container(
          width: 120,
          decoration: BoxDecoration(
            color: isSelected ? Colors.indigo.shade100 : Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                // ignore: deprecated_member_use
                color: Colors.grey.withOpacity(0.15),
                blurRadius: 10,
                offset: const Offset(0, 6),
              ),
            ],
            border: isSelected
                ? Border.all(color: Colors.indigo, width: 2)
                : null,
          ),
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 36,
                color: isSelected ? Colors.indigo : Colors.grey,
              ),
              const SizedBox(height: 12),
              commonText.textInter(
                text: label,
                size: 16,
                color: isSelected ? Colors.indigo : Colors.black,
                fontWeight: FontWeight.w600,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
