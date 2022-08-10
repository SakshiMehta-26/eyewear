import 'dart:async';
import 'package:get/get.dart';
import 'package:lenskart/screen/auth/phone_screen.dart';

class SplashController extends GetxController{
  @override
  void onInit() {
    Timer(const Duration(seconds: 5), () => Get.to((PhoneScreen())));
    super.onInit();
  }
}