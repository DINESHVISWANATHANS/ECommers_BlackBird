import 'package:black_bird/Features/Add%20Seller/View/Pages/SellerStep_2.dart';
import 'package:black_bird/Features/Home/View/Pages/bottom_nav_bar.dart';
import 'package:black_bird/Features/Home/View/Pages/homepage.dart';
import 'package:black_bird/Features/Add%20Seller/View/Pages/Get_Started.dart';
import 'package:black_bird/Features/Add%20Seller/View/Pages/SellerStep_1.dart';
import 'package:black_bird/Features/Seller%20Dashboard/View/Pages/Seller_Dashboard.dart';
import 'package:black_bird/routes/app_routes.dart';
import 'package:get/get_navigation/src/routes/get_route.dart';

class AppPages {
  static final routes =[
    GetPage(
      name: Routes.homepage,
      page: ()=> Homepage(),
    ),
    GetPage(
      name: Routes.bottomNavigation,
      page: ()=> BottomNavBar(),
    ),
    GetPage(
      name: Routes.sellerstep1,
      page: ()=> Sellerstep1(),
    ),
    GetPage(
      name: Routes.sellerstep2,
      page: ()=> Sellerstep2(),
    ),
    GetPage(
      name: Routes.getStarted,
      page: ()=> GetStarted(),
    ),
    GetPage(
      name: Routes.sellerdashboard,
      page: ()=> SellerDashboard(),
    ),
  ];
}