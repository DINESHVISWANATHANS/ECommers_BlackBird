import 'package:black_bird/Features/Home/View/Pages/homepage.dart';
import 'package:black_bird/Features/Home/ViewModel/bottomnav_controller.dart';
import 'package:black_bird/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

// ignore: must_be_immutable
class BottomNavBar extends StatelessWidget {
  BottomNavBar({super.key});
  BottomnavController bottomnav = Get.find<BottomnavController>();
  @override
  Widget build(BuildContext context) {
    List<Widget> page = [Homepage(), Homepage(), Homepage(), Homepage()];
    return Obx(() {
      return Scaffold(
        body: page[0],
        bottomNavigationBar: BottomNavigationBar(
          elevation: 0,
          iconSize: 25,
          type: BottomNavigationBarType.fixed,
          selectedItemColor: Theme.of(context).primaryColor,
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          unselectedIconTheme: IconThemeData(
            color: Theme.of(context).canvasColor,
          ),
          unselectedLabelStyle: TextStyle(
            fontFamily: 'Urbanist',
            fontSize: 10,
            fontWeight: FontWeight.w500,
          ),
          selectedLabelStyle: TextStyle(
            fontFamily: 'Urbanist',
            fontSize: 10,
            fontWeight: FontWeight.w500,
          ),
          items: [
            BottomNavigationBarItem(
              icon: ImageIcon(AssetImage("assets/icons/Home.png")),
              label: "Home",
            ),
            BottomNavigationBarItem(
              icon: ImageIcon(AssetImage("assets/icons/Categories.png")),
              label: "Categories",
            ),
            BottomNavigationBarItem(
              icon: ImageIcon(AssetImage("assets/icons/MyOrders.png")),
              label: "My Orders",
            ),
            BottomNavigationBarItem(
              icon: ImageIcon(AssetImage("assets/icons/Account.png")),
              label: "Account",
            ),
            BottomNavigationBarItem(
              icon: ImageIcon(AssetImage("assets/icons/Sell.png")),
              label: "Be a seller",
            ),
          ],
          currentIndex: bottomnav.currentIndex.value,
          onTap: (val) {
            if (val == 4) {
              _showBottomSheet(context);
            } else {
              bottomnav.changeIndex(val);
            }
          },
        ),
      );
    });
  }

  void _showBottomSheet(BuildContext context) {
    Get.bottomSheet(
      enterBottomSheetDuration: Duration(microseconds: 200),
      exitBottomSheetDuration: Duration(microseconds: 200),
      barrierColor: Colors.transparent,
      Container(
        height: MediaQuery.of(context).size.height * 0.33,
        decoration: BoxDecoration(
          color: Theme.of(context).scaffoldBackgroundColor,
          borderRadius: BorderRadius.horizontal(
            left: Radius.circular(15),
            right: Radius.circular(15),
          ),
          boxShadow: [
            BoxShadow(
              color: Color(0xff00000000),
              blurRadius: 4,
              offset: Offset(0, 4),
              blurStyle: BlurStyle.solid,
            ),
            BoxShadow(
              color: Color(0xff00000000),
              blurRadius: 6.4,
              offset: Offset(0, 0),
              blurStyle: BlurStyle.solid,
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(),
            SizedBox(
              height: MediaQuery.of(context).size.height * 0.1,
              child: Image.asset("assets/images/Be a seller.png"),
            ),
            Column(
              children: [
                Text(
                  "You're about to activate your Seller Account.",
                  style: TextStyle(
                    fontFamily: 'Urbanist',
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: Theme.of(context).primaryColor,
                  ),
                ),
                SizedBox(height: 10),
                Text(
                  "Once activated, you'll unlock your seller dashboard. Start uploading your products, customizing your page, and reaching followers who truly love what you create.",
                  style: TextStyle(
                    fontFamily: 'Urbanist',
                    fontSize: 10,
                    fontWeight: FontWeight.w500,
                    color: Theme.of(context).textTheme.bodyLarge?.color,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
            Container(
              height: 40,
              decoration: BoxDecoration(
                color: Theme.of(context).primaryColor,
                borderRadius: BorderRadius.circular(15),
              ),
              child: ElevatedButton(
                onPressed: () {
                  Get.toNamed(Routes.sellerstep1);
                },
                style: ButtonStyle(
                  backgroundColor: MaterialStateProperty.all<Color>(
                    Colors.transparent,
                  ),
                  shadowColor: MaterialStateProperty.all<Color>(
                    Colors.transparent,
                  ),
                ),
                child: Text(
                  "Activate my Seller Account",
                  style: TextStyle(
                    fontFamily: 'Urbanist',
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Theme.of(context).scaffoldBackgroundColor,
                  ),
                ),
              ),
            ),
            SizedBox(),
          ],
        ),
      ),
    );
  }
}
