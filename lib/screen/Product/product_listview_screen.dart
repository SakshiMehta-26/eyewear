import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:lenskart/constants/colors.dart';
import 'package:lenskart/constants/images.dart';
import 'package:lenskart/controller/product_controller.dart';
import 'package:lenskart/controller/search_controller.dart';
import 'package:lenskart/screen/Camera/tap_to_capture_screen.dart';
import 'package:lenskart/screen/Filter/filter_screen.dart';
import 'package:lenskart/screen/Product/ProductView/product_grid_view.dart';
import 'package:lenskart/screen/Product/ProductView/product_listview.dart';
import 'package:lenskart/widgets/common_button.dart';
import 'package:lenskart/widgets/common_text_widget.dart';

class ProductListViewScreen extends StatelessWidget {
  final ProductController productController = Get.put(ProductController());
  final SearchController searchController = Get.put(SearchController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: white,
      body: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          Column(
            children: [
              ///AppBar view
              appBarView(),
              Expanded(
                child: ScrollConfiguration(
                  behavior: MyBehavior(),
                  child: SingleChildScrollView(
                    child: Obx(
                     ()=> Column(
                        children: [
                          ///Banner view
                          bannerView(),
                          ///ProductListView1
                          productController.gridSelected.isTrue?ProductListView():ProductGridView(),
                          SizedBox(
                            height: 30,
                          ),
                          Container(
                            height: 45,
                            width: 200,
                            color: appThemeColor,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                TextWidget.poppinsMediumText(
                                    color: white,
                                    text: "Load More ",
                                    fontSize: 16
                                ),
                                Icon(Icons.keyboard_arrow_down,size: 25,color: white,)
                              ],
                            ),
                          ),
                          SizedBox(
                            height: 30,
                          ),
                          SizedBox(
                            height: 140,
                            child: ListView.builder(
                              itemCount: searchController.topSearchList.length,
                              shrinkWrap: true,
                              padding: EdgeInsets.only(left: 25,right: 15),
                              scrollDirection: Axis.horizontal,
                              itemBuilder: (context, index) => Padding(
                                padding: const EdgeInsets.only(right: 12.0),
                                child: Column(
                                  children: [
                                    Image.asset(
                                      searchController.topSearchList[index]["image"],
                                      height: 100,
                                      width: 100,
                                    ),
                                    SizedBox(
                                      height: 10,
                                    ),
                                    SizedBox(
                                      height: 28,
                                      width: 100,
                                      child:  TextWidget.poppinsMediumText(
                                          text: searchController.topSearchList[index]
                                          ["text"],
                                          fontSize: 9,
                                          color: black4A48,
                                          textAlign: TextAlign.center),
                                    )
                                  ],
                                ),
                              ),),
                          ),
                          SizedBox(
                            height: 120,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              )
            ],
          ),
          ///bottom view
          bottomView()
        ],
      ),
    );
  }

  Widget appBarView() {
    return Padding(
      padding: const EdgeInsets.only(bottom:4.0),
      child: Container(
        width: Get.width,
        decoration: BoxDecoration(color: white, boxShadow: [
          BoxShadow(
              color: black.withOpacity(0.10),
              blurRadius: 16,
              offset: Offset(0, 0))
        ]),
        child: AppBar(
          backgroundColor: white,
          elevation: 0,
          leading: InkWell(
              onTap: () {
                Get.back();
              },
              child: Icon(
                Icons.arrow_back,
                color: black4A48,
                size: 28,
              )),
          centerTitle: true,
          title: TextWidget.poppinsSemiBoldText(
              text: "All Eyeglasses", color: black4A48, fontSize: 16),
          actions: [
            Padding(
              padding: const EdgeInsets.only(top: 12.0, bottom: 12.0, right: 15),
              child: Container(
                height: 32,
                width: 60,
                decoration: BoxDecoration(
                    color: white,
                    borderRadius: BorderRadius.circular(3),
                    boxShadow: [
                      BoxShadow(
                          color: black.withOpacity(0.10),
                          blurRadius: 16,
                          spreadRadius: 0),
                    ]),
                child: Padding(
                  padding: const EdgeInsets.all(2.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Obx(
                          () => Container(
                            height: double.infinity,
                            decoration: BoxDecoration(
                                color: productController.gridSelected.value
                                    ? appThemeColor
                                    : greyEC,
                                borderRadius: BorderRadius.only(
                                    topLeft: Radius.circular(3),
                                    bottomLeft: Radius.circular(3))),
                            child: Padding(
                              padding: const EdgeInsets.all(4.0),
                              child: InkWell(
                                  onTap: () {
                                    if (productController.gridSelected.isTrue ||
                                        productController.listSelected.isTrue) {
                                      productController.gridSelected(false);
                                      productController.listSelected(false);
                                    }
                                    productController.gridSelected(true);
                                  },
                                  child: SvgPicture.asset(
                                    Images.gridSvg,
                                    color: productController.gridSelected.value
                                        ? white
                                        : black4A48,
                                  )),
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        child: Obx(
                          () => Container(
                            height: double.infinity,
                            decoration: BoxDecoration(
                                color: productController.listSelected.value
                                    ? appThemeColor
                                    : greyEC,
                                borderRadius: BorderRadius.only(
                                    bottomRight: Radius.circular(3),
                                    topRight: Radius.circular(3))),
                            child: Padding(
                              padding: const EdgeInsets.all(4.0),
                              child: InkWell(
                                  onTap: () {
                                    if (productController.gridSelected.isTrue ||
                                        productController.listSelected.isTrue) {
                                      productController.gridSelected(false);
                                      productController.listSelected(false);
                                    }
                                    productController.listSelected(true);
                                  },
                                  child: SvgPicture.asset(
                                    Images.listSvg,
                                    color: productController.listSelected.value
                                        ? white
                                        : black4A48,
                                  )),
                            ),
                          ),
                        ),
                      )
                    ],
                  ),
                ),
              ),
            )
          ],
        ),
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

  Widget bottomView(){
    return Container(
      height: 95,
      width: Get.width,
      decoration: BoxDecoration(
          color: white,
          boxShadow: [
            BoxShadow(
                color: black.withOpacity(0.10),
                blurRadius: 16,
                offset: Offset(0,-4)
            )
          ]
      ),
      alignment: Alignment.center,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 25.0),
        child: MaterialButton(
          onPressed: (){
            Get.to(FilterScreen());
          },
          color: appThemeColor,
          height: 55,
          minWidth: Get.width,
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10)
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SvgPicture.asset(Images.arrowsDownUp),
              TextWidget.poppinsMediumText(
                  color: white,
                  fontSize: 16,
                  text: "Filter + Sort"
              ),
            ],
          ),
        ),
      ),
    );
  }


}
