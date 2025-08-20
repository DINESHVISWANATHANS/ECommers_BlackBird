import 'package:black_bird/Features/Add%20Seller/ViewModel/Animation_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

// ignore: must_be_immutable
class Textformanimat extends StatelessWidget {
  final String titel;
  Textformanimat({super.key, required this.titel});
  Animationscontroller anima = Get.find<Animationscontroller>();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: MediaQuery.of(context).size.height * 0.08,
          child: Stack(
            children: [
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Container(
                  height: MediaQuery.of(context).size.height * 0.055,
                  decoration: BoxDecoration(
                    color: Theme.of(context).scaffoldBackgroundColor,
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(color: Theme.of(context).dividerColor),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6.0,
                      vertical: 2,
                    ),
                    child: TextFormField(
                      onTap: () {
                        anima.changeTop(titel);
                      },
                      style: TextStyle(
                        fontFamily: 'Urbanist',
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                        color: Theme.of(context).textTheme.bodyMedium?.color,
                      ),
                      cursorColor: Theme.of(context).primaryColor,
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: Colors.white,
                        border: InputBorder.none,
                        enabledBorder: InputBorder.none,
                        focusedBorder: InputBorder.none,
                      ),
                    ),
                  ),
                ),
              ),
              Obx(() {
                double topValue = anima.tops[titel] ?? 15.0;
                return AnimatedPositioned(
                  top: topValue,
                  left: 10,
                  duration: Duration(microseconds: 2000),
                  child: Container(
                    color: Theme.of(context).scaffoldBackgroundColor,
                    child: Text(
                      titel,
                      style: TextStyle(
                        fontFamily: 'Urbanist',
                        fontWeight: FontWeight.w600,
                        fontSize: 12,
                        color: Theme.of(context).secondaryHeaderColor,
                      ),
                    ),
                  ),
                );
              }),
            ],
          ),
        ),
        SizedBox(height: MediaQuery.of(context).size.height * 0.02),
      ],
    );
  }
}
