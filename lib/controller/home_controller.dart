import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lenskart/constants/colors.dart';
import 'package:lenskart/constants/images.dart';

class HomeController extends GetxController with GetSingleTickerProviderStateMixin{
  List<Map> dataList = [
    {"image":Images.face,"text":"Frame Size"},
    {"image":Images.threeDIcon,"text":"3D Try on"},
    {"image":Images.presentation,"text":"My Prescription"},
    {"image":Images.computerGlasses,"text":"Computer Glasses"},
    {"image":Images.deliveryTime,"text":"Delivery Time"},
    {"image":Images.ourStore,"text":"Our Stores"},
  ];

  List<Map> categoryList = [
    {"image":Images.eyeGlassesPng,"text":"Eyeglasses","color":lightPurpleEBE9},
    {"image":Images.computerGlasses2,"text":"Computer Glasses","color":lightBrownF2EE},
    {"image":Images.contactLenses,"text":"Contact Lens","color":lightPinkF6F1},
    {"image":Images.sunGlasses,"text":"Sunglasses","color":lightBlueF1F6},
    {"image":Images.powerSunGlasses,"text":"Power Sunglasses","color":lightPurpleEBE9},
    {"image":Images.readingGlasses,"text":"Reading Glasses","color":lightBlueF0F6},
    {"image":Images.accessories,"text":"Accessories","color":lightBrownF2EE},
    {"image":Images.progessiveLens,"text":"Progressive Lens","color":lightGreenF0f2},
  ];

  List<Map> recommendedProductList = [
    {"image":Images.eyeGlassesPng},
    {"image":Images.computerGlasses2},
    {"image":Images.eyeGlassesPng},
    {"image":Images.eyeGlassesPng},
  ];

  final List<Tab> myTabs = <Tab>[
    Tab(text: 'All'),
    Tab(text: 'Man'),
    Tab(text: 'Women'),
    Tab(text: 'Kids'),
  ];

  late TabController controller;

  // ignore: prefer_typing_uninitialized_variables
  var selectedIndex=0;

  void onIndexChange(index){
    selectedIndex=index;
    update();
  }

  @override
  void onInit() {
    super.onInit();
    controller = TabController(vsync: this, length: myTabs.length);
  }

  @override
  void onClose() {
    controller.dispose();
    super.onClose();
  }
}