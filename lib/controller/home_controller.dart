import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lenskart/constants/colors.dart';
import 'package:lenskart/constants/images.dart';
import 'package:lenskart/screen/Camera/tap_to_capture_screen.dart';
import 'package:lenskart/screen/EyeGlasses/eyeglasses_screen.dart';
import 'package:lenskart/screen/Home/HomerView/delivery_time_screen.dart';
import 'package:lenskart/screen/Product/product_listview_screen.dart';
import 'package:lenskart/screen/SavedPower/saved_power_screen.dart';

List recommendedImageList1 = [Images.yellowSvg,Images.blueSvg,Images.pinkSvg];
List recommendedImageList2 = [Images.list2Image1,Images.list2Image2,Images.list2Image3];
List recommendedImageList3 = [Images.list3Image1];
List recommendedImageList4 = [Images.list4Image1,Images.list4Image2,Images.list4Image3];
List recommendedImageList5 = [Images.list5Image1,Images.list5Image2,Images.list5Image3];
List recommendedImageList6 = [Images.list6Image1,Images.list6Image2,Images.list6Image3];
List recommendedImageList7 = [Images.list7Image1];
List recommendedImageList8 = [Images.list8Image1,Images.list8Image2,Images.list8Image3];
List recommendedImageList9 = [Images.list9Image1,Images.list9Image2,Images.list9Image3];
List recommendedImageList10 = [Images.list10Image1,Images.list10Image2];

class HomeController extends GetxController with GetSingleTickerProviderStateMixin{

  List<Map> dataList = [
    {"image":Images.face,"text":"Frame Size","onTap":(){
      Get.to(TapToCaptureScreen());
    }},
    {"image":Images.threeDIcon,"text":"3D Try on","onTap":(){
      Get.to(TapToCaptureScreen());
    }},
    {"image":Images.presentation,"text":"My Prescription","onTap":(){
      Get.to(SavedPowerScreen());
    }},
    {"image":Images.computerGlasses,"text":"Computer Glasses","onTap":(){
      Get.to(ProductListViewScreen());
    }},
    {"image":Images.deliveryTime,"text":"Delivery Time","onTap":(){Get.to(DeliveryScreen());}},
    {"image":Images.ourStore,"text":"Our Stores","onTap":(){}},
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

  List<Map> popularCategoryList = [
    {"image":Images.eyeGlassesPng,"text":"Good-buy Sale","color":lightPurpleEBE9},
    {"image":Images.computerGlasses2,"text":"New Arrivals","color":lightBrownF2EE},
    {"image":Images.readingGlasses,"text":"Bestsellers","color":lightBlueF0F6},
    {"image":Images.sunGlasses,"text":"Computer glasses","color":lightBlueF1F6},
    {"image":Images.powerSunGlasses,"text":"Transparents","color":lightPurpleEBE9},
    {"image":Images.progessiveLens,"text":"Rounds","color":lightGreenF0f2},
  ];

  List<Map> shopOurCollectionList = [
    {"image":Images.progessiveLens,"text":"Rich Acetate","color":lightGreenF0f2},
    {"image":Images.sunGlasses,"text":"Rich Acetate","color":lightBlueF1F6},
    {"image":Images.powerSunGlasses,"text":"Supreme Steel","color":lightPurpleEBE9},
    {"image":Images.eyeGlassesPng,"text":"Titanium Flex","color":lightPurpleEBE9},
    {"image":Images.computerGlasses2,"text":"TR Flex","color":lightBrownF2EE},
    {"image":Images.readingGlasses,"text":"Rounds","color":lightBlueF0F6},
  ];




  List<Map> recommendedProductList = [
    {"image":Images.eyeGlassesPng,"price":"₹ 3000","text":"Jules","list":recommendedImageList1,"selectedIndex":0.obs},
    {"image":Images.computerGlasses2,"price":"₹ 3000","text":"Brie","list":recommendedImageList2,"selectedIndex":0.obs},
    {"image":Images.recommendedListImage3,"price":"₹ 3000","text":"Cove","list":recommendedImageList3,"selectedIndex":0.obs},
    {"image":Images.recommendedListImage4,"price":"₹ 3000","text":"Bryn","list":recommendedImageList4,"selectedIndex":0.obs},
    {"image":Images.recommendedListImage5,"price":"₹ 3000","text":"Lane","list":recommendedImageList5,"selectedIndex":0.obs},
    {"image":Images.recommendedListImage6,"price":"₹ 3000","text":"Shiloh","list":recommendedImageList6,"selectedIndex":0.obs},
    {"image":Images.recommendedListImage7,"price":"₹ 3000","text":"Bailey","list":recommendedImageList7,"selectedIndex":0.obs},
    {"image":Images.recommendedListImage8,"price":"₹ 3000","text":"Skylar","list":recommendedImageList8,"selectedIndex":0.obs},
    {"image":Images.recommendedListImage9,"price":"₹ 3000","text":"Millie","list":recommendedImageList9,"selectedIndex":0.obs},
    {"image":Images.recommendedListImage10,"price":"₹ 3000","text":"Mazie","list":recommendedImageList10,"selectedIndex":0.obs},
  ];

  List<Map> satisfactionList = [
    {"image":Images.satisfactionListImage1,"text":"The Ideal Fit","subText":"Our premium eyewear is light on the eyes and heavy on cutting-edge features like despoke nose-pads and multiple sizes."},
    {"image":Images.satisfactionListImage2,"text":"Master Craftsmanship","subText":"Our premium eyewear is light on the eyes and heavy on cutting-edge features like despoke nose-pads and multiple sizes."},
    {"image":Images.satisfactionListImage3,"text":"Superior Lenscaps","subText":"Our premium eyewear is light on the eyes and heavy on cutting-edge features like despoke nose-pads and multiple sizes."},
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