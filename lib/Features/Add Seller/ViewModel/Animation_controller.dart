import 'package:get/get.dart';

class Animationscontroller extends GetxController {
  RxMap<String, double> tops = <String, double>{
    'Shop/Brand Name': 15.0,
    'City/Location': 15.0,
    'Contact Number': 15.0,
    'Shop Categories': 15.0,
    'GST (Optional)': 15.0,
    'Instagram Account': 15.0,
  }.obs;

  void changeTop(String key) {
    tops.updateAll((k, v) => k == key ? 0.0 : 15.0);
  }
}

