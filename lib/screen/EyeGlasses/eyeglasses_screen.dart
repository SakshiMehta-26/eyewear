import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lenskart/constants/colors.dart';
import 'package:lenskart/constants/images.dart';
import 'package:lenskart/controller/eyeglass_controller.dart';
import 'package:lenskart/screen/Camera/tap_to_capture_screen.dart';
import 'package:lenskart/screen/Home/HomerView/nearby_store_view.dart';
import 'package:lenskart/screen/Product/product_listview_screen.dart';
import 'package:lenskart/widgets/common_appbar.dart';
import 'package:lenskart/widgets/common_button.dart';
import 'package:lenskart/widgets/common_grid.dart';
import 'package:lenskart/widgets/common_list_view.dart';
import 'package:lenskart/widgets/common_text_widget.dart';

class EyeglassesScreen extends StatelessWidget {
  final EyeGlassController eyeGlassController = Get.put(EyeGlassController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: white,
      body: Column(
        children: [
          ///appBar view
          CommonAppBar.commonAppBar(text: "Eyeglasses"),
          Expanded(
            child: ScrollConfiguration(
              behavior: MyBehavior(),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    ///top view
                    topView(),

                    ///Explore By Shape View
                    exploreByShopView(),

                    ///Shop By Brand view
                    shopByBrandView(),

                    ///visit Near By store view
                    NearByStoreView()
                  ],
                ),
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget topView() {
    return Column(
      children: [
        InkWell(
          onTap: (){
            Get.to(ProductListViewScreen());
          },
          child: Image.asset(
            Images.eyeGlassBannerImage,
            height: 220,
            width: Get.width,
            fit: BoxFit.cover,
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(left: 25.0,right: 25,top: 13,bottom: 25),
          child: Row(
            children: [
              commonColumn(image:Images.topSearchPersonImage4,text: "Premium Eyeglasses" ),
              SizedBox(
                width: 13,
              ),
              commonColumn(image:Images.topSearchPersonImage5,text: "New Arrivals" ),
              SizedBox(
                width: 13,
              ),
              commonColumn(image:Images.topSearchPersonImage6,text: "Bestsellers" ),
            ],
          ),
        )
        /*LayoutBuilder(
          builder: (context, constraints) => GridView.count(
            childAspectRatio: MediaQuery.of(context).size.aspectRatio * 3 / 2.2,
            shrinkWrap: true,
            crossAxisCount: 3,
            crossAxisSpacing: 12.5,
            padding: EdgeInsets.only(top: 13, left: 25, right: 25),
            physics: NeverScrollableScrollPhysics(),
            children: List.generate(
                eyeGlassController.personList.length,
                (index) => InkWell(
                  onTap: (){
                    Get.to(ProductListViewScreen());
                  },
                  child: Column(
                        children: [
                          Image.asset(
                            eyeGlassController.personList[index]["image"],
                            height: 100,
                            width: 100,
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          TextWidget.poppinsMediumText(
                              text: eyeGlassController.personList[index]["text"],
                              fontSize: 9,
                              color: black4A48,
                              textAlign: TextAlign.center)
                        ],
                      ),
                )).toList(),
          ),
        )*/
      ],
    );
  }

  Widget exploreByShopView() {
    return Column(
      children: [
        TextWidget.poppinsMediumText(
            text: "Explore by Shape", fontSize: 20, color: black4A48),
        CommonEyeGlassesGrid(
          list: eyeGlassController.exploreByShapeList,
        ),
        Align(
          alignment: Alignment.topLeft,
          child: Padding(
            padding: EdgeInsets.only(left: 25),
            child: TextWidget.poppinsSemiBoldText(
                color: black4A48,
                fontSize: 18,
                text: "Find your Frame Size with AI"),
          ),
        ),
        SizedBox(
          height: 25,
        ),
        InkWell(
          onTap: (){
            Get.to(TapToCaptureScreen());
          },
          child: Image.asset(
            Images.homeBanner2,
            height: 161,
            width: Get.width,
            fit: BoxFit.cover,
          ),
        ),
        CommonEyeGlassesGrid(
          list: eyeGlassController.exploreByShapeList2,
        )
      ],
    );
  }

  Widget shopByBrandView() {
    return Column(
      children: [
        TextWidget.poppinsMediumText(
            text: "Shop by Brand", fontSize: 20, color: black4A48),
        SizedBox(
          height: 15,
        ),
        Image.asset(
          Images.shopByBrandImage,
          height: 51,
          width: 150,
        ),
        SizedBox(
          height: 30,
        ),
        CommonShopByBrandListView(list: eyeGlassController.shopByBrandList,),
        SizedBox(
          height: 15,
        ),
        Image.asset(Images.lenskartAirImage,width: 70,height: 50,),
        SizedBox(
          height: 30,
        ),
        CommonShopByBrandListView(list: eyeGlassController.shopByBrandList2,),
      ],
    );
  }

  Widget commonColumn({image, text}){
    return Expanded(
      child: InkWell(
        onTap: (){
          Get.to(ProductListViewScreen());
        },
        child: Column(
          children: [
            Image.asset(
              image,
              // height: 100,
              // width: 100,
            ),
            SizedBox(
              height: 10,
            ),
            TextWidget.poppinsMediumText(
                text: text,
                fontSize: 9,
                color: black4A48,
                textAlign: TextAlign.center)
          ],
        ),
      ),
    );
  }
}
