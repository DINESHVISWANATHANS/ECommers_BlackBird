import 'package:black_bird/Features/Add%20Seller/View/Widget/Textformanimat.dart';
import 'package:black_bird/Features/Add%20Seller/View/Widget/getstartedbuttom.dart';
import 'package:black_bird/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class Sellerstep2 extends StatelessWidget {
  Sellerstep2({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'black bird',
                        style: TextStyle(
                          fontFamily: 'BethEllen',
                          fontWeight: FontWeight.w400,
                          fontSize: 19,
                          color: Theme.of(context).dialogBackgroundColor,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      Text(
                        'Seller Profile Setup',
                        style: TextStyle(
                          fontFamily: 'Urbanist',
                          fontWeight: FontWeight.w600,
                          fontSize: 23,
                          color: Theme.of(context).primaryColor,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                  Container(
                    height: 25,
                    width: 70,
                    decoration: BoxDecoration(
                      color: Theme.of(context).disabledColor,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Center(
                      child: Text(
                        'Back',
                        style: TextStyle(
                          fontFamily: 'Urbanist',
                          fontWeight: FontWeight.w500,
                          fontSize: 14,
                          color: Theme.of(context).dialogBackgroundColor,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                ],
              ),
              Column(
                children: [
                  Textformanimat(titel: "Shop/Brand Name"),
                  Textformanimat(titel: "City/Location"),
                  Textformanimat(titel: "Contact Number"),
                  Textformanimat(titel: "Shop Categories"),
                  Textformanimat(titel: "GST (Optional)"),
                  Textformanimat(titel: "Instagram Account"),
                ],
              ),
              SizedBox(),
              SizedBox(),
              SizedBox(),
              Getstartedbuttom(
                name: "Get Started",
                function: () {
                  Get.toNamed(Routes.getStarted);
                },
              ),
              SizedBox(),
            ],
          ),
        ),
      ),
    );
  }
}
