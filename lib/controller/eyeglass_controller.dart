import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lenskart/constants/images.dart';

class EyeGlassController extends GetxController{
  List<Map> personList = [
    {"image":Images.topSearchPersonImage4,"text":"Premium Eyeglasses"},
    {"image":Images.topSearchPersonImage5,"text":"New Arrivals"},
    {"image":Images.topSearchPersonImage6,"text":"Bestsellers"},
  ];

  List<Map> exploreByShapeList = [
    {"image":Images.exploreByShapeImage1,'text':"Rectangle","subText":"300+ Options"},
    {"image":Images.exploreByShapeImage2,'text':"Round","subText":"70+ Options"},
    {"image":Images.exploreByShapeImage3,'text':"Square","subText":"92+ Options"},
    {"image":Images.exploreByShapeImage4,'text':"Geometric","subText":"80+ Options"},
  ];

  List<Map> exploreByShapeList2 = [
    {"image":Images.exploreByShapeImage5,'text':"Wayfarer","subText":"30+ Options"},
    {"image":Images.exploreByShapeImage6,'text':"Aviator","subText":"20+ Options"},
    {"image":Images.exploreByShapeImage7,'text':"Hexagon","subText":"10+ Options"},
    {"image":Images.exploreByShapeImage8,'text':"Cat Eye","subText":"70+ Options"},
    {"image":Images.exploreByShapeImage9,'text':"Half Rim","subText":"100+ Options"},
    {"image":Images.exploreByShapeImage10,'text':"Rimless","subText":"40+ Options"},
  ];

  List<Map> shopByBrandList = [
    {"image":Images.shopByBrandImage1,"color":Color(0xff817C80),"text":"Blend Edit"},
    {"image":Images.shopByBrandImage2,"color":Color(0xffEBA435),"text":"HD Acetate"},
    {"image":Images.shopByBrandImage3,"color":Color(0xff6D84BA),"text":"Classic Acetate"},
    {"image":Images.shopByBrandImage4,"color":Color(0xff7A97A7),"text":"Sleek Steel"},
  ];

  List<Map> shopByBrandList2 = [
    {"image":Images.shopByBrandImage5,"color":Color(0xff8BA3C4),"text":"Wrep"},
    {"image":Images.shopByBrandImage6,"color":Color(0xffB89054),"text":"Essentials"},
    {"image":Images.shopByBrandImage7,"color":Color(0xff6D84BA),"text":"Switch"},
    {"image":Images.shopByBrandImage8,"color":Color(0xff7A97A7),"text":"Flex"},
    {"image":Images.shopByBrandImage9,"color":Color(0xff817C80),"text":"Fusion"},
  ];
}