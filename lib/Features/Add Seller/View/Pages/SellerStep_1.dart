import 'package:black_bird/Features/Add%20Seller/View/Widget/getstartedbuttom.dart';
import 'package:black_bird/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/get_navigation.dart';

class Sellerstep1 extends StatelessWidget {
  const Sellerstep1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(),
            Column(
              children: [
                SizedBox(
                  height: MediaQuery.of(context).size.height * 0.15,
                  child: Image.asset(
                    "assets/images/paper bag with receipt.png",
                  ),
                ),
                SizedBox(height: 50),
                Text(
                  "Welcome, Thanush !",
                  style: TextStyle(
                    fontFamily: 'Urbanist',
                    fontSize: 23,
                    fontWeight: FontWeight.w600,
                    color: Theme.of(context).primaryColor,
                  ),
                  textAlign: TextAlign.center,
                ),
                Text(
                  "Ready to sell what you love?",
                  style: TextStyle(
                    fontFamily: 'Urbanist',
                    fontSize: 23,
                    fontWeight: FontWeight.w600,
                    color: Theme.of(context).primaryColor,
                  ),
                  textAlign: TextAlign.center,
                ),
                Text(
                  "Let’s set up your shop in 2 simple steps.",
                  style: TextStyle(
                    fontFamily: 'Urbanist',
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: Theme.of(context).canvasColor,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
            Getstartedbuttom(
              name: "Get Started",
              function: () {
                Get.toNamed(Routes.sellerstep2);
              },
            ),
          ],
        ),
      ),
    );
  }
}
