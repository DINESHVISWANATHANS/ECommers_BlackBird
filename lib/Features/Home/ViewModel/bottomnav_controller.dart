import 'package:get/get.dart';

class BottomnavController extends GetxController{
  static BottomnavController get to => Get.find();

  var currentIndex = 0.obs;

  void changeIndex(int newindex){
    currentIndex.value = newindex;
  }

}