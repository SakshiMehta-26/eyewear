import 'package:get/get.dart';
import 'package:lenskart/constants/images.dart';
import 'package:lenskart/controller/home_controller.dart';

class ProductController extends GetxController{
  var gridSelected = true.obs;
  var listSelected = false.obs;

  var isSwitch = false.obs;

  var sliderIndex = 0.obs;

  List<Map> productList1 = [
    {"image":Images.recommendedListImage5,"price":"₹ 3000","text":"Blu","list":recommendedImageList5,"selectedIndex":0.obs},
    {"image":Images.recommendedListImage8,"price":"₹ 3000","text":"Skylar","list":recommendedImageList8,"selectedIndex":0.obs},
    {"image":Images.recommendedListImage9,"price":"₹ 3000","text":"Millie","list":recommendedImageList9,"selectedIndex":0.obs},
    {"image":Images.recommendedListImage4,"price":"₹ 3000","text":"Bryn","list":recommendedImageList4,"selectedIndex":0.obs},
    {"image":Images.eyeGlassesPng,"price":"₹ 3000","text":"Jules","list":recommendedImageList1,"selectedIndex":0.obs},
  ];

  List<Map> productList2 = [
    {"image":Images.recommendedListImage6,"price":"₹ 3000","text":"Shiloh","list":recommendedImageList6,"selectedIndex":0.obs},
    {"image":Images.recommendedListImage7,"price":"₹ 3000","text":"Bailey","list":recommendedImageList7,"selectedIndex":0.obs},
    {"image":Images.computerGlasses2,"price":"₹ 3000","text":"Brie","list":recommendedImageList2,"selectedIndex":0.obs},
    {"image":Images.recommendedListImage3,"price":"₹ 3000","text":"Cove","list":recommendedImageList3,"selectedIndex":0.obs},
    {"image":Images.recommendedListImage10,"price":"₹ 3000","text":"Mazie","list":recommendedImageList10,"selectedIndex":0.obs},
  ];


  List<Map> productList3 = [
    {"image":Images.recommendedListImage5,"price":"₹ 3000","text":"Lane","list":recommendedImageList5,"selectedIndex":0.obs},
    {"image":Images.recommendedListImage8,"price":"₹ 3000","text":"Skylar","list":recommendedImageList8,"selectedIndex":0.obs},
    {"image":Images.recommendedListImage9,"price":"₹ 3000","text":"Millie","list":recommendedImageList9,"selectedIndex":0.obs},
    {"image":Images.recommendedListImage4,"price":"₹ 3000","text":"Bryn","list":recommendedImageList4,"selectedIndex":0.obs},
    {"image":Images.eyeGlassesPng,"price":"₹ 3000","text":"Jules","list":recommendedImageList1,"selectedIndex":0.obs},
  ];
  List<Map> colorOptionList = [
    {"image":Images.recommendedListImage5,"price":"₹ 3000","text":"Lane","list":recommendedImageList5,"selectedIndex":0.obs},
    {"image":Images.recommendedListImage8,"price":"₹ 3000","text":"Skylar","list":recommendedImageList8,"selectedIndex":0.obs},
    {"image":Images.recommendedListImage9,"price":"₹ 3000","text":"Millie","list":recommendedImageList9,"selectedIndex":0.obs},
    {"image":Images.recommendedListImage4,"price":"₹ 3000","text":"Bryn","list":recommendedImageList4,"selectedIndex":0.obs},
    {"image":Images.eyeGlassesPng,"price":"₹ 3000","text":"Jules","list":recommendedImageList1,"selectedIndex":0.obs},
    {"image":Images.recommendedListImage6,"price":"₹ 3000","text":"Shiloh","list":recommendedImageList6,"selectedIndex":0.obs},
    {"image":Images.recommendedListImage7,"price":"₹ 3000","text":"Bailey","list":recommendedImageList7,"selectedIndex":0.obs},
    {"image":Images.computerGlasses2,"price":"₹ 3000","text":"Brie","list":recommendedImageList2,"selectedIndex":0.obs},
    {"image":Images.recommendedListImage3,"price":"₹ 3000","text":"Cove","list":recommendedImageList3,"selectedIndex":0.obs},
    {"image":Images.recommendedListImage10,"price":"₹ 3000","text":"Mazie","list":recommendedImageList10,"selectedIndex":0.obs},
  ];

  List<Map> recentViewList = [
    {"image":Images.recommendedListImage5,"price":"₹ 3000","text":"Lane","list":recommendedImageList5,"selectedIndex":0.obs},
    {"image":Images.recommendedListImage8,"price":"₹ 3000","text":"Skylar","list":recommendedImageList8,"selectedIndex":0.obs},
    {"image":Images.recommendedListImage9,"price":"₹ 3000","text":"Millie","list":recommendedImageList9,"selectedIndex":0.obs},
    {"image":Images.recommendedListImage4,"price":"₹ 3000","text":"Bryn","list":recommendedImageList4,"selectedIndex":0.obs},
    {"image":Images.eyeGlassesPng,"price":"₹ 3000","text":"Jules","list":recommendedImageList1,"selectedIndex":0.obs},
    {"image":Images.recommendedListImage6,"price":"₹ 3000","text":"Shiloh","list":recommendedImageList6,"selectedIndex":0.obs},
    {"image":Images.recommendedListImage7,"price":"₹ 3000","text":"Bailey","list":recommendedImageList7,"selectedIndex":0.obs},
    {"image":Images.computerGlasses2,"price":"₹ 3000","text":"Brie","list":recommendedImageList2,"selectedIndex":0.obs},
    {"image":Images.recommendedListImage3,"price":"₹ 3000","text":"Cove","list":recommendedImageList3,"selectedIndex":0.obs},
    {"image":Images.recommendedListImage10,"price":"₹ 3000","text":"Mazie","list":recommendedImageList10,"selectedIndex":0.obs},
  ];

  List<Map> viewSimilarList = [
    {"image":Images.recommendedListImage5,"price":"₹ 3000","text":"Lane","list":recommendedImageList5,"selectedIndex":0.obs},
    {"image":Images.recommendedListImage8,"price":"₹ 3000","text":"Skylar","list":recommendedImageList8,"selectedIndex":0.obs},
    {"image":Images.recommendedListImage9,"price":"₹ 3000","text":"Millie","list":recommendedImageList9,"selectedIndex":0.obs},
    {"image":Images.recommendedListImage4,"price":"₹ 3000","text":"Bryn","list":recommendedImageList4,"selectedIndex":0.obs},
    {"image":Images.eyeGlassesPng,"price":"₹ 3000","text":"Jules","list":recommendedImageList1,"selectedIndex":0.obs},
    {"image":Images.recommendedListImage6,"price":"₹ 3000","text":"Shiloh","list":recommendedImageList6,"selectedIndex":0.obs},
    {"image":Images.recommendedListImage7,"price":"₹ 3000","text":"Bailey","list":recommendedImageList7,"selectedIndex":0.obs},
    {"image":Images.computerGlasses2,"price":"₹ 3000","text":"Brie","list":recommendedImageList2,"selectedIndex":0.obs},
    {"image":Images.recommendedListImage3,"price":"₹ 3000","text":"Cove","list":recommendedImageList3,"selectedIndex":0.obs},
    {"image":Images.recommendedListImage10,"price":"₹ 3000","text":"Mazie","list":recommendedImageList10,"selectedIndex":0.obs},
  ];


  List<Map> gridList1 = [
    {"image":Images.recommendedListImage5,"price":"₹ 3000","text":"Lane","list":recommendedImageList5,"selectedIndex":0.obs},
    {"image":Images.recommendedListImage8,"price":"₹ 3000","text":"Skylar","list":recommendedImageList8,"selectedIndex":0.obs},
    {"image":Images.recommendedListImage9,"price":"₹ 3000","text":"Millie","list":recommendedImageList9,"selectedIndex":0.obs},
    {"image":Images.recommendedListImage4,"price":"₹ 3000","text":"Bryn","list":recommendedImageList4,"selectedIndex":0.obs},
    {"image":Images.eyeGlassesPng,"price":"₹ 3000","text":"Jules","list":recommendedImageList1,"selectedIndex":0.obs},
    {"image":Images.recommendedListImage6,"price":"₹ 3000","text":"Shiloh","list":recommendedImageList6,"selectedIndex":0.obs},
    {"image":Images.recommendedListImage7,"price":"₹ 3000","text":"Bailey","list":recommendedImageList7,"selectedIndex":0.obs},
    {"image":Images.computerGlasses2,"price":"₹ 3000","text":"Brie","list":recommendedImageList2,"selectedIndex":0.obs},
    {"image":Images.recommendedListImage3,"price":"₹ 3000","text":"Cove","list":recommendedImageList3,"selectedIndex":0.obs},
    {"image":Images.recommendedListImage10,"price":"₹ 3000","text":"Mazie","list":recommendedImageList10,"selectedIndex":0.obs},
  ];

  List<Map> gridList2 = [
    {"image":Images.recommendedListImage10,"price":"₹ 3000","text":"Mazie","list":recommendedImageList10,"selectedIndex":0.obs},
    {"image":Images.recommendedListImage3,"price":"₹ 3000","text":"Cove","list":recommendedImageList3,"selectedIndex":0.obs},
    {"image":Images.computerGlasses2,"price":"₹ 3000","text":"Brie","list":recommendedImageList2,"selectedIndex":0.obs},
    {"image":Images.recommendedListImage7,"price":"₹ 3000","text":"Bailey","list":recommendedImageList7,"selectedIndex":0.obs},
    {"image":Images.recommendedListImage6,"price":"₹ 3000","text":"Shiloh","list":recommendedImageList6,"selectedIndex":0.obs},
    {"image":Images.eyeGlassesPng,"price":"₹ 3000","text":"Jules","list":recommendedImageList1,"selectedIndex":0.obs},
    {"image":Images.recommendedListImage4,"price":"₹ 3000","text":"Bryn","list":recommendedImageList4,"selectedIndex":0.obs},
    {"image":Images.recommendedListImage9,"price":"₹ 3000","text":"Millie","list":recommendedImageList9,"selectedIndex":0.obs},
    {"image":Images.recommendedListImage8,"price":"₹ 3000","text":"Skylar","list":recommendedImageList8,"selectedIndex":0.obs},
    {"image":Images.recommendedListImage5,"price":"₹ 3000","text":"Lane","list":recommendedImageList5,"selectedIndex":0.obs},
  ];

  List imageList = [
    Images.recommendedListImage6,
    Images.recommendedListImage7,
    Images.recommendedListImage8,
    Images.recommendedListImage9
  ];

  var selectedIndex = 0.obs;

  List<Map> colorList = [
    {"image":Images.list5Image1},
    {"image":Images.list5Image2},
    {"image":Images.list5Image3},
  ];

  List productDetailImageList = [
    Images.productDetailImage1,
    Images.productDetailImage2,
    Images.productDetailImage3,
    Images.productDetailImage4,
    Images.productDetailImage5,
    Images.productDetailImage6,
    Images.productDetailImage7,
    Images.productDetailImage8,
  ];


  List<Map> reviewList = [
    {"name":"Abhay Y.","rating":"4.0","review":"Good","description":"good","date":"28 Jul, 22"},
    {"name":"Shiva","rating":"4.0","review":"Rajput","description":"Waooo fantastic really good one","date":"16 Jul, 22"},
    {"name":"Archit A.","rating":"5.0","review":"Nice product..","description":"Feels sturdy and of good quality","date":"15 Jul, 22"},
    {"name":"Durlov","rating":"5.0","review":"Looks good feel good","description":"This one is the best you can go for it is very worth the money from my perspective blue coating is better than green coating and looks very much trendier in...","date":"14 Jul, 22"},
    {"name":"Sanchit D.","rating":"4.0","review":"Review","description":"Very Comfortable","date":"30 Jun, 22"},
    {"name":"Abhay Y.","rating":"4.0","review":"Good","description":"good","date":"28 Jul, 22"},
    {"name":"Shiva","rating":"4.0","review":"Rajput","description":"Waooo fantastic really good one","date":"16 Jul, 22"},
    {"name":"Archit A.","rating":"5.0","review":"Nice product..","description":"Feels sturdy and of good quality","date":"15 Jul, 22"},
    {"name":"Durlov","rating":"5.0","review":"Looks good feel good","description":"This one is the best you can go for it is very worth the money from my perspective blue coating is better than green coating and looks very much trendier in...","date":"14 Jul, 22"},
    {"name":"Sanchit D.","rating":"4.0","review":"Review","description":"Very Comfortable","date":"30 Jun, 22"},
  ];

  List<Map> ratingList = [
    {"star":"5","value":"79%","percent":0.70},
    {"star":"4","value":"15%","percent":0.15},
    {"star":"3","value":" 6%","percent":0.06},
    {"star":"2","value":" 0%","percent":0.0},
    {"star":"1 ","value":" 0%","percent":0.0},
  ];
}
