import 'package:black_bird/Core/theme/theme.dart';
import 'package:black_bird/Core/theme/theme_controller.dart';
import 'package:black_bird/Features/Home/ViewModel/bottomnav_controller.dart';
import 'package:black_bird/Features/Add%20Seller/ViewModel/Animation_controller.dart';
import 'package:black_bird/Features/Seller%20Dashboard/ViewModel/Items_collactions.dart';
import 'package:black_bird/routes/app_pages.dart';
import 'package:black_bird/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initServices();
  runApp(MyApp());
}

Future<void> initServices() async {
  Get.put(ThemeController());
  Get.put(BottomnavController());
  Get.put(Animationscontroller());
  Get.put(ItemsCollactions());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GetBuilder<ThemeController>(
      builder: (themeController) {
        return GetMaterialApp(
          title: 'Black Bird',
          theme: AppTheme.lightThemeMode,
          darkTheme: AppTheme.darkThemeMode,
          themeMode: themeController.themeData == AppTheme.darkThemeMode
              ? ThemeMode.dark
              : ThemeMode.light,
          // themeMode: ThemeMode.light,
          debugShowCheckedModeBanner: false,
          initialRoute: Routes.bottomNavigation,
          getPages: AppPages.routes,
          // home: BottomNavBar(),
        );
      },
    );
  }
}
