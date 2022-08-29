

import 'package:get/get.dart';

var frameShapeList = [
  {"text":"Aviator"},
  {"text":"Cat Eye"},
  {"text":"Clubmaster"},
  {"text":"Hexagonal"},
  {"text":"Rectangle"},
  {"text":"Round"},
  {"text":"Wayfarer"},
];

var frameTypeList = [
  {"text":"Full Rim"},
  {"text":"Half Rim"},
  {"text":"Rimless"},
];

var frameSizeList = [
  {"text":"Extra Narrow (126-129 mm)"},
  {"text":"Narrow (130-133 mm)"},
  {"text":"Medium (134-137 mm)"},
  {"text":"Wide (138-141 mm)"},
  {"text":"Extra Wide (>=142 mm)"},
];

var colorList = [
  {"text":"Bi-Colour"},
  {"text":"Black"},
  {"text":"Blue"},
  {"text":"Brown"},
  {"text":"Brown Tortoise"},
  {"text":"Gold"},
  {"text":"Green"},
  {"text":"Grey"},
  {"text":"Gunmetal"},
  {"text":"Maroon"},
  {"text":"Orange"},
  {"text":"Pink"},
  {"text":"Purple"},
  {"text":"Red"},
  {"text":"Silver"},
  {"text":"Tortoise"},
  {"text":"Transparent"},
];

var materialList = [
  {"text":"Italian Acetate"},
  {"text":"TR90"},
  {"text":"Titanium"},
  {"text":"Stainless Steel"},
];

var prescriptionList = [
  {"text":"Bifocal/Progressive Supported"}
];

var genderList = [
  {"text":"Men"},
  {"text":"Women"},
];

var priceList = [
  {"text":"Less than ₹ 3000"},
  {"text":"3.5 stars & above"},
  {"text":"₹ 4000 - ₹ 4999"},
  {"text":"₹ 5000 & above"},
];

var customerRatingList = [
  {"text":"4.5 stars & above"},
  {"text":"3.5 stars & above"},
];

var sortingList = [
  {"text":"Most Relevant (Default)"},
  {"text":"Price: Low To High"},
  {"text":"Price: High To Low"},
  {"text":"New Arrivals"},
  {"text":"Frame Size: Low To High"},
  {"text":"Frame Size: High To Low"},
  {"text":"Customer Rating: High To Low"},
];


class FilterController extends GetxController {
   List<Map> filterList = [
    {"text":"Frame Shape","list":frameShapeList,"selectedIndex":0.obs},
    {"text":"Frame Type","list":frameTypeList,"selectedIndex":0.obs},
    {"text":"Frame Size","list":frameSizeList,"selectedIndex":0.obs},
    {"text":"Colour","list":colorList,"selectedIndex":0.obs},
    {"text":"Material","list":materialList,"selectedIndex":0.obs},
    {"text":"Prescription Type","list":prescriptionList,"selectedIndex":0.obs},
    {"text":"Gender","list":genderList,"selectedIndex":0.obs},
    {"text":"Price","list":priceList,"selectedIndex":0.obs},
    {"text":"Customer Rating","list":customerRatingList,"selectedIndex":0.obs},
    {"text":"Sorting","list":sortingList,"selectedIndex":0.obs},
  ];





}
