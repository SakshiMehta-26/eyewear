import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:lenskart/constants/colors.dart';
import 'package:lenskart/constants/images.dart';
import 'package:lenskart/controller/home_controller.dart';
import 'package:lenskart/widgets/common_button.dart';
import 'package:lenskart/widgets/common_text_widget.dart';

class HomeScreen extends StatelessWidget {
  final HomeController homeController = Get.put(HomeController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: white,
      appBar: AppBar(
        backgroundColor: white,
        elevation: 1.5,
        leading: Padding(
          padding: const EdgeInsets.all(12.0),
          child: SvgPicture.asset(Images.menu),
        ),
        centerTitle: true,
        title: SvgPicture.asset(Images.eyeShades),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Image.asset(Images.homeProfileImage),
          )
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            ///Search View
            searchView(),

            ///Sale Banner
            saleBannerView(),

            ///category View
            categoryView(),

            ///Banner View
            bannerView(),

            ///Nearby Store View
            nearByStoreView(),

            ///Recommended View
            recommendationsView()
          ],
        ),
      ),
    );
  }

  Widget searchView() {
    return Container(
      width: Get.width,
      decoration: BoxDecoration(color: white, boxShadow: [
        BoxShadow(
            color: black.withOpacity(0.10),
            blurRadius: 16,
            offset: Offset(0, 4))
      ]),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 20),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25),
              child: Container(
                // height: 50,
                // width: Get.width,
                decoration: BoxDecoration(
                    color: white,
                    borderRadius: BorderRadius.circular(10),
                    boxShadow: [
                      BoxShadow(
                        color: black1010.withOpacity(0.10),
                        blurRadius: 16,
                      )
                    ]),
                child: TextFormField(
                    cursorColor: black4A48,
                    style: TextStyle(
                        fontFamily: poppinsRegularFont,
                        color: black4A48,
                        fontSize: 14),
                    decoration: InputDecoration(
                      isDense: true,
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide(color: white, width: 1)),
                      enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide(color: white, width: 1)),
                      focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide(color: white, width: 1)),
                      hintText: "Type to search...",
                      hintStyle: TextStyle(
                          color: greyA2A7,
                          fontSize: 14,
                          fontFamily: poppinsRegularFont),
                      suffixIcon: Container(
                        height: 50,
                        width: 51,
                        decoration: BoxDecoration(
                            color: black4A48,
                            borderRadius: BorderRadius.only(
                                topRight: Radius.circular(10),
                                bottomRight: Radius.circular(10))),
                        child:
                            Icon(CupertinoIcons.search, color: white, size: 25),
                      ),
                    )),
              ),
            ),
            SizedBox(
              height: 20,
            ),
            SizedBox(
              height: 120,
              child: ScrollConfiguration(
                behavior: MyBehavior(),
                child: ListView.builder(
                  padding:
                      EdgeInsets.only(left: 25, right: 10, top: 10, bottom: 10),
                  itemBuilder: (context, index) => Padding(
                    padding: const EdgeInsets.only(right: 15.0),
                    child: Container(
                      height: 120,
                      width: 120,
                      decoration: BoxDecoration(
                          color: white,
                          borderRadius: BorderRadius.circular(8),
                          boxShadow: [
                            BoxShadow(
                              color: black.withOpacity(0.10),
                              blurRadius: 16,
                            )
                          ]),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset(
                            homeController.dataList[index]["image"],
                            height: 55,
                            width: 55,
                          ),
                          SizedBox(
                            height: 5,
                          ),
                          TextWidget.poppinsMediumText(
                              color: black4A48,
                              fontSize: 9,
                              text: homeController.dataList[index]["text"])
                        ],
                      ),
                    ),
                  ),
                  itemCount: homeController.dataList.length,
                  shrinkWrap: true,
                  scrollDirection: Axis.horizontal,
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget saleBannerView() {
    return Image.asset(
      Images.saleBanner,
      height: 420,
      width: Get.width,
    );
  }

  Widget categoryView() {
    return Container(
      width: Get.width,
      decoration: BoxDecoration(color: white, boxShadow: [
        BoxShadow(
            color: black.withOpacity(0.08),
            blurRadius: 16,
            offset: Offset(0, 4))
      ]),
      child: Column(
        children: [
          Align(
            alignment: Alignment.topLeft,
            child: TabBar(
              tabs: homeController.myTabs,
              padding: EdgeInsets.only(left: 15),
              isScrollable: true,
              unselectedLabelColor: black4A48,
              labelStyle:
                  TextStyle(fontFamily: poppinsMediumFont, fontSize: 18),
              unselectedLabelStyle:
                  TextStyle(fontFamily: poppinsMediumFont, fontSize: 18),
              labelColor: appThemeColor,
              controller: homeController.controller,
              indicatorSize: TabBarIndicatorSize.label,
              indicatorColor: appThemeColor,
              indicatorWeight: 2,
            ),
          ),
          LayoutBuilder(
            builder: (context, constraints) => GridView.count(
              padding:
                  EdgeInsets.only(left: 20, right: 20, top: 30, bottom: 25),
              childAspectRatio:
                  MediaQuery.of(context).size.aspectRatio * 3 / 1.5,
              shrinkWrap: true,
              crossAxisCount: 3,
              crossAxisSpacing: 12.5,
              mainAxisSpacing: 13,
              physics: NeverScrollableScrollPhysics(),
              children: List.generate(
                homeController.categoryList.length,
                (index) => Container(
                  decoration: BoxDecoration(
                      color: homeController.categoryList[index]["color"],
                      borderRadius: BorderRadius.circular(8)),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        homeController.categoryList[index]["image"],
                        height: index == 2 || index == 6 ? 50 : 60,
                        width: 60,
                      ),
                      index == 2 || index == 6
                          ? SizedBox(
                              height: 9,
                            )
                          : SizedBox.shrink(),
                      TextWidget.poppinsMediumText(
                          color: black4A48,
                          text: homeController.categoryList[index]["text"],
                          fontSize: 9)
                    ],
                  ),
                ),
              ).toList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget bannerView() {
    return Image.asset(
      Images.homeBanner2,
      height: 161,
      width: Get.width,
    );
  }

  Widget nearByStoreView() {
    return Container(
      width: Get.width,
      decoration: BoxDecoration(color: white, boxShadow: [
        BoxShadow(
            color: black.withOpacity(0.10),
            blurRadius: 16,
            offset: Offset(0, 4))
      ]),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 15),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TextWidget.poppinsSemiBoldText(
                    text: "Visit Nearby Store", color: black4A48, fontSize: 16),
                TextWidget.poppinsRegularText(
                    text: 'View All', fontSize: 14, color: appThemeColor)
              ],
            ),
            SizedBox(
              height: 20,
            ),
            Row(
              children: [
                TextWidget.poppinsRegularText(
                    text: 'Hrirambapa Nagar', fontSize: 14, color: black4A48),
                TextWidget.poppinsRegularText(
                    text: " 2.75 Km away", color: appThemeColor, fontSize: 14),
              ],
            ),
            SizedBox(
              height: 5,
            ),
            TextWidget.poppinsRegularText(
                color: greyA2A7,
                fontSize: 14,
                text:
                    "Shop No 53, Hrirambapa Nagar, Varachha Main Road, Near HP Petrol Pump"),
            Image.asset(
              Images.lenskartShopImage,
              height: 221,
              width: Get.width,
            ),
            CommonButton(
              onTap: () {},
              text: "Directions".toUpperCase(),
            )
          ],
        ),
      ),
    );
  }

  Widget recommendationsView() {
    final List recommendedList = ["Bestsellers", "New Arrivals"];

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.only(left: 25,bottom: 25),
            child: TextWidget.poppinsSemiBoldText(
                text: "Our Recommendations", fontSize: 16, color: black4A48),
          ),
          GetBuilder<HomeController>(
            init: HomeController(),
            builder: (controller) => SizedBox(
              height: 24,
              child: ListView.builder(
                padding: EdgeInsets.only(left: 25),
                itemCount: recommendedList.length,
                scrollDirection: Axis.horizontal,
                physics: NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) => Padding(
                  padding: const EdgeInsets.only(right: 30),
                  child: InkWell(
                    onTap: (){
                      controller.onIndexChange(index);
                    },
                    child: Column(
                      children: [
                        TextWidget.poppinsMediumText(
                          text: recommendedList[index],
                          color: controller.selectedIndex==index?appThemeColor:black4A48,
                          fontSize: 14
                        ),
                        controller.selectedIndex==index?Container(
                          height: 2,
                          width: 23,
                          color: appThemeColor,
                        ):Container()
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),

        ],
      ),
    );
  }
}
