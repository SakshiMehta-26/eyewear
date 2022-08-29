import 'package:get/get.dart';
import 'package:lenskart/constants/images.dart';
import 'package:lenskart/controller/home_controller.dart';

class SearchController extends GetxController{
   List<Map> topSearchList = [
     {"image":Images.topSearchPersonImage1,"text":"Vincent Chase Eyeglasses"},
     {"image":Images.topSearchPersonImage2,"text":"Vincent Chase Sunglasses"},
     {"image":Images.topSearchPersonImage3,"text":"Budget Contact Lenses"},
     {"image":Images.topSearchPersonImage4,"text":"Summer Carnival Sunglasses"},
     {"image":Images.topSearchPersonImage5,"text":"Premium Eyeglasses"},
     {"image":Images.topSearchPersonImage6,"text":"Bestsellers"},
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

   List<Map> bestSellerList = [
     {"image":Images.recommendedListImage6,"price":"₹ 3000","text":"Shiloh","list":recommendedImageList6,"selectedIndex":0.obs},
     {"image":Images.recommendedListImage7,"price":"₹ 3000","text":"Bailey","list":recommendedImageList7,"selectedIndex":0.obs},
     {"image":Images.computerGlasses2,"price":"₹ 3000","text":"Brie","list":recommendedImageList2,"selectedIndex":0.obs},
     {"image":Images.recommendedListImage3,"price":"₹ 3000","text":"Cove","list":recommendedImageList3,"selectedIndex":0.obs},
     {"image":Images.recommendedListImage10,"price":"₹ 3000","text":"Mazie","list":recommendedImageList10,"selectedIndex":0.obs},
     {"image":Images.recommendedListImage5,"price":"₹ 3000","text":"Lane","list":recommendedImageList5,"selectedIndex":0.obs},
     {"image":Images.recommendedListImage8,"price":"₹ 3000","text":"Skylar","list":recommendedImageList8,"selectedIndex":0.obs},
     {"image":Images.recommendedListImage9,"price":"₹ 3000","text":"Millie","list":recommendedImageList9,"selectedIndex":0.obs},
     {"image":Images.recommendedListImage4,"price":"₹ 3000","text":"Bryn","list":recommendedImageList4,"selectedIndex":0.obs},
     {"image":Images.eyeGlassesPng,"price":"₹ 3000","text":"Jules","list":recommendedImageList1,"selectedIndex":0.obs},
   ];

   List<Map> newArrivalList = [
     {"image":Images.recommendedListImage3,"price":"₹ 3000","text":"Cove","list":recommendedImageList3,"selectedIndex":0.obs},
     {"image":Images.recommendedListImage10,"price":"₹ 3000","text":"Mazie","list":recommendedImageList10,"selectedIndex":0.obs},
     {"image":Images.recommendedListImage5,"price":"₹ 3000","text":"Lane","list":recommendedImageList5,"selectedIndex":0.obs},
     {"image":Images.recommendedListImage8,"price":"₹ 3000","text":"Skylar","list":recommendedImageList8,"selectedIndex":0.obs},
     {"image":Images.recommendedListImage9,"price":"₹ 3000","text":"Millie","list":recommendedImageList9,"selectedIndex":0.obs},
     {"image":Images.recommendedListImage4,"price":"₹ 3000","text":"Bryn","list":recommendedImageList4,"selectedIndex":0.obs},
     {"image":Images.eyeGlassesPng,"price":"₹ 3000","text":"Jules","list":recommendedImageList1,"selectedIndex":0.obs},
     {"image":Images.recommendedListImage6,"price":"₹ 3000","text":"Shiloh","list":recommendedImageList6,"selectedIndex":0.obs},
     {"image":Images.recommendedListImage7,"price":"₹ 3000","text":"Bailey","list":recommendedImageList7,"selectedIndex":0.obs},
     {"image":Images.computerGlasses2,"price":"₹ 3000","text":"Brie","list":recommendedImageList2,"selectedIndex":0.obs},
   ];


}