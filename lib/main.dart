import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:interview_task/utils/app_theme.dart';
import 'routes/app_pages.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  await Hive.openBox('authBox');
  await Hive.openBox('postsBox'); 
  final box = Hive.box('authBox');
  final bool isLogged = box.get('isLogged', defaultValue: false);

  runApp(MyApp(isLogged: isLogged));
}


class MyApp extends StatelessWidget {
  final bool isLogged;

  const MyApp({required this.isLogged});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Hiring Task App',
       theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.system,  // follow device's dark/light mode
      debugShowCheckedModeBanner: false,
       initialRoute: isLogged ? '/dashboard' : '/login',
      getPages: AppPages.pages,
  
    );
  }
}
