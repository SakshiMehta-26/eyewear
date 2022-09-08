import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:lenskart/constants/colors.dart';
import 'package:lenskart/constants/images.dart';
import 'package:lenskart/controller/home_controller.dart';
import 'package:lenskart/screen/Camera/tap_to_capture_screen.dart';
import 'package:lenskart/screen/Home/HomerView/category_view.dart';
import 'package:lenskart/screen/Home/HomerView/nearby_store_view.dart';
import 'package:lenskart/screen/Home/HomerView/popular_category_view.dart';
import 'package:lenskart/screen/Home/HomerView/recommenendations_view.dart';
import 'package:lenskart/screen/Home/HomerView/satifaction_view.dart';
import 'package:lenskart/screen/Home/HomerView/search_view.dart';
import 'package:lenskart/screen/Home/HomerView/shop_our_collection_view.dart';
import 'package:lenskart/screen/Product/product_listview_screen.dart';
import 'package:lenskart/widgets/commom_widgets.dart';
import 'package:lenskart/widgets/common_appbar.dart';
import 'package:lenskart/widgets/common_button.dart';


class HomeScreen extends StatelessWidget {
  final HomeController homeController = Get.put(HomeController());
  final GlobalKey<ScaffoldState> _key = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _key,
      drawer: commonDrawer(
        onTap:(){
          Navigator.pop(context);
        }
      ),
      backgroundColor: white,
      body: Column(
        children: [
          ///AppBar
          CommonAppBar.commonHomeAppbar(onTap: (){
            _key.currentState!.openDrawer();
          }),
          SizedBox(
            height: 10,
          ),
          Expanded(
            child: ScrollConfiguration(
              behavior: MyBehavior(),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    ///Search View
                    SearchView(),

                    ///Sale Banner
                    saleBannerView(),

                    ///category View
                    CategoryView(),

                    ///Banner View
                    bannerView(),

                    ///Nearby Store View
                    NearByStoreView(),

                    ///Recommended View
                    RecommendationsView(),

                    ///Banner2 view
                    banner2View(),

                    ///satisfactionView
                    SatisfactionView(),

                    ///Banner2 view
                    banner3View(),

                    ///popular Category view
                    PopularCategoryView(),

                    ///shop our collection view
                    ShopOurCollectionView()
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget saleBannerView() {
    return InkWell(
      onTap: (){
        Get.to(ProductListViewScreen());
      },
      child: Image.asset(
        Images.saleBanner,
        height: 420,
        width: Get.width,
        fit: BoxFit.cover,
      ),
    );
  }

  Widget bannerView() {
    return InkWell(
      onTap: (){
        Get.to(TapToCaptureScreen());
      },
      child: Image.asset(
        Images.homeBanner2,
        height: 161,
        width: Get.width,
        fit: BoxFit.cover,
      ),
    );
  }

  Widget banner2View() {
    return InkWell(
      onTap: (){
        Get.to(ProductListViewScreen());
      },
      child: Image.asset(
        Images.webBanner,
        height: 101,
        width: Get.width,
        fit: BoxFit.cover,
      ),
    );
  }

  Widget banner3View() {
    return InkWell(
      onTap: (){
        Get.to(ProductListViewScreen());
      },
      child: Image.asset(
        Images.homeBanner3,
        height: 101,
        width: Get.width,
        fit: BoxFit.cover,
      ),
    );
  }
}
