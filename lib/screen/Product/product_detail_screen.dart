import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:lenskart/constants/colors.dart';
import 'package:lenskart/constants/images.dart';
import 'package:lenskart/controller/product_controller.dart';
import 'package:lenskart/screen/Cart/select_address_screen.dart';
import 'package:lenskart/screen/Home/HomerView/nearby_store_view.dart';
import 'package:lenskart/screen/Product/product_listview_screen.dart';
import 'package:lenskart/screen/Product/select_prescription_type_screen.dart';
import 'package:lenskart/screen/Product/specification_screen.dart';
import 'package:lenskart/screen/Review/all_review_screen.dart';
import 'package:lenskart/screen/Review/write_review_screen.dart';
import 'package:lenskart/widgets/commom_widgets.dart';
import 'package:lenskart/widgets/common_appbar.dart';
import 'package:lenskart/widgets/common_button.dart';
import 'package:lenskart/widgets/common_list_view.dart';
import 'package:lenskart/widgets/common_text_widget.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';

class ProductDetailScreen extends StatelessWidget {
  final ProductController productController = Get.put(ProductController());

  @override
  Widget build(BuildContext context) {
    print("Width::::::${Get.width}");
    return Scaffold(
      backgroundColor: white,
      body: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          Column(
            children: [
              CommonAppBar.commonAppBar(text: "Eyeshades Blu"),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      ///top view
                      topView(),
                      SizedBox(
                        height: 15,
                      ),

                      ///banner view
                      bannerView(),
                      SizedBox(
                        height: 20,
                      ),

                      ///check delivery option view
                      checkDeliveryOptionView(),

                      ///colorOption List View
                      colorOptionListView(),

                      ///description view
                      descriptionView(),

                      ///product detail view
                      productDetailView(),

                      ///Nearby store view
                      NearByStoreView(),

                      ///about product view
                      aboutProductView(),

                      ///rating & review view
                      ratingReviewView(),

                      ///recent view
                      recentView(),

                      ///similar product view
                      viewSimilarView()
                    ],
                  ),
                ),
              )
            ],
          ),
          bottomView()
        ],
      ),
    );
  }

  Widget topView() {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 5.0, right: 20, top: 25),
          child: Row(
            children: [
              Obx(
                () => Transform.scale(
                  scale: 0.6,
                  child: CupertinoSwitch(
                    value: productController.isSwitch.value,
                    activeColor: appThemeColor,
                    onChanged: (val) {
                      productController.isSwitch.value = val;
                    },
                  ),
                ),
              ),
              TextWidget.poppinsRegularText(
                  text: "Product View 3D Try On",
                  color: black4A48,
                  fontSize: 14),
              Spacer(),
              SvgPicture.asset(
                Images.shareIcon,
                color: black4A48,
              ),
            ],
          ),
        ),
        SizedBox(
          height: 60,
        ),
        CarouselSlider.builder(
          itemCount: productController.imageList.length,
          itemBuilder: (context, index, realIndex) => Image.asset(
            productController.imageList[index],
            height: 100,
            width: 300,
            fit: BoxFit.fill,
          ),
          options: CarouselOptions(
            autoPlay: true,
            height: 100,
            enableInfiniteScroll: true,
            enlargeCenterPage: true,
            viewportFraction: 1,
            onPageChanged: (index, reason) {
              productController.sliderIndex.value = index;
            },
          ),
        ),
        SizedBox(
          height: 40,
        ),
        Stack(
          alignment: Alignment.centerRight,
          children: [
            Obx(
              () => Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  for (int i = 0; i < productController.imageList.length; i++)
                    Padding(
                      padding: EdgeInsets.all(2.0),
                      child: Container(
                        height:
                            i == productController.sliderIndex.value ? 5 : 5,
                        width:
                            i == productController.sliderIndex.value ? 40 : 10,
                        decoration: BoxDecoration(
                            color: i == productController.sliderIndex.value
                                ? appThemeColor
                                : greyE0E0,
                            borderRadius: BorderRadius.circular(10)),
                      ),
                    ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(right: 20.0),
              child: Icon(
                Icons.favorite_outline,
                color: black4A48,
                size: 28,
              ),
            )
          ],
        ),
        SizedBox(
          height: 30,
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SizedBox(
                height: 35,
                child: ListView.builder(
                  itemCount: productController.colorList.length,
                  shrinkWrap: true,
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, index) => Padding(
                    padding: const EdgeInsets.only(right: 25.0),
                    child: Obx(
                      () => InkWell(
                          onTap: () {
                            productController.selectedIndex.value = index;
                          },
                          child: productController.selectedIndex.value == index
                              ? Container(
                                  height: 30,
                                  width: 30,
                                  decoration: BoxDecoration(
                                      color: Colors.white,
                                      shape: BoxShape.circle,
                                      border: Border.all(
                                          color: black4A48, width: 0.75)),
                                  alignment: Alignment.center,
                                  child: SvgPicture.asset(
                                    productController.colorList[index]["image"],
                                    height: 24,
                                    width: 24,
                                  ),
                                )
                              : SvgPicture.asset(
                                  productController.colorList[index]["image"],
                                  height: 24,
                                  width: 24,
                                )),
                    ),
                  ),
                ),
              ),
              MaterialButton(
                onPressed: () {},
                height: 35,
                minWidth: 110,
                color: appThemeColor,
                child: TextWidget.poppinsMediumText(
                    color: white, fontSize: 14, text: "View Similar"),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(5)),
              )
            ],
          ),
        ),
        SizedBox(
          height: 20,
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Stack(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextWidget.poppinsSemiBoldText(
                      text: "Eyeshades Blu", fontSize: 18, color: black4A48),
                  SizedBox(
                    height: 5,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      TextWidget.poppinsRegularText(
                          text: "Tortoise Full Rim Wayfarer",
                          color: black4A48,
                          fontSize: 14),
                      TextWidget.poppinsRegularText(
                          text: "12199 bought",
                          color: appThemeColor,
                          fontSize: 14)
                    ],
                  ),
                  SizedBox(
                    height: 5,
                  ),
                  TextWidget.poppinsRegularText(
                      text: "Frame Width: 139 mm",
                      color: greyA2A7,
                      fontSize: 14),
                  SizedBox(
                    height: 5,
                  ),
                  TextWidget.poppinsRegularText(
                      text: "Frame Size: Wide", color: greyA2A7, fontSize: 14),
                  SizedBox(
                    height: 5,
                  ),
                  TextWidget.poppinsRegularText(
                      text: "70% Off on ₹ 3000",
                      color: appThemeColor,
                      fontSize: 14),
                  SizedBox(
                    height: 5,
                  ),
                  TextWidget.poppinsRegularText(
                      text: "Code: EYECON", color: greyC2C2, fontSize: 14),
                ],
              ),
              Positioned(
                right: 0,
                top: 60,
                child: InkWell(
                  onTap: () {
                    Get.to(AllReviewScreen());
                  },
                  child: Row(
                    children: [
                      Container(
                        height: 30,
                        width: 40,
                        decoration: BoxDecoration(
                            color: appThemeColor,
                            borderRadius: BorderRadius.circular(5)),
                        alignment: Alignment.center,
                        child: TextWidget.poppinsSemiBoldText(
                            color: white, fontSize: 14, text: "4.7"),
                      ),
                      SizedBox(
                        width: 5,
                      ),
                      TextWidget.poppinsRegularText(
                          text: "(83)", fontSize: 14, color: black4A48)
                    ],
                  ),
                ),
              )
            ],
          ),
        )
      ],
    );
  }

  Widget bannerView() {
    return Image.asset(
      Images.productDetailBanner,
      width: Get.width,
      height: 40,
      fit: BoxFit.cover,
    );
  }

  Widget checkDeliveryOptionView() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextWidget.poppinsSemiBoldText(
              color: black4A48, fontSize: 18, text: "Check Delivery Options"),
          SizedBox(
            height: 18,
          ),
          InkWell(
            onTap: () {
              Get.to(SelectAddressScreen());
            },
            child: Container(
              height: 50,
              width: Get.width,
              decoration: BoxDecoration(
                  color: white,
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: [
                    BoxShadow(
                        color: black1010.withOpacity(0.10), blurRadius: 16)
                  ]),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15.0),
                child: Row(
                  children: [
                    Icon(
                      Icons.location_on_outlined,
                      color: black4A48,
                    ),
                    SizedBox(
                      width: 15,
                    ),
                    TextWidget.poppinsRegularText(
                        text: "6R5M+PG6, Patel Nagar,\nSurat - 395008",
                        color: black4A48,
                        fontSize: 12),
                    Spacer(),
                    TextWidget.poppinsRegularText(
                        color: appThemeColor, text: "CHANGE", fontSize: 14)
                  ],
                ),
              ),
            ),
          ),
          SizedBox(
            height: 20,
          ),
          commonProductDetailWidget(Images.home, "Home Delivery -",
              "Get your frame delivered at your doorsteps"),
          SizedBox(
            height: 20,
          ),
          commonProductDetailWidget(Images.storeFront, "Pickup from Srore -",
              "Nearest Store is 2.58 Km away"),
          SizedBox(
            height: 25,
          ),
        ],
      ),
    );
  }

  Widget colorOptionListView() {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              TextWidget.poppinsSemiBoldText(
                  text: "Color Options", fontSize: 16, color: black4A48),
              InkWell(
                onTap: () {
                  Get.to(ProductListViewScreen());
                },
                child: TextWidget.poppinsRegularText(
                    color: appThemeColor, fontSize: 14, text: "View All"),
              )
            ],
          ),
        ),
        CommonListView(
          list: productController.colorOptionList,
        )
      ],
    );
  }

  Widget descriptionView() {
    return ListView.builder(
      physics: NeverScrollableScrollPhysics(),
      itemCount: productController.productDetailImageList.length,
      shrinkWrap: true,
      itemBuilder: (context, index) =>
          Image.asset(productController.productDetailImageList[index]),
    );
  }

  Widget productDetailView() {
    return Column(
      children: [
        SizedBox(
          height: 20,
        ),
        productDetailCommonColumn("How Does BLU Block Lenses work?"),
        SizedBox(
          height: 20,
        ),
        productDetailCommonColumn("Will it fit me?"),
        SizedBox(
          height: 20,
        ),
        productDetailCommonColumn("What material are Blu Block Glasses..."),
        SizedBox(
          height: 20,
        ),
      ],
    );
  }

  Widget aboutProductView() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 25.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 20,
          ),
          TextWidget.poppinsSemiBoldText(
              text: "About the Product", color: black4A48, fontSize: 16),
          SizedBox(
            height: 10,
          ),
          TextWidget.poppinsRegularText(
              text:
                  "Blue Block Phone & Computer Glasses: Black Full Rim Wayfarer eyeshades Blu LB E14058-C1",
              fontSize: 14,
              color: black4A48),
          SizedBox(
            height: 10,
          ),
          TextWidget.poppinsRegularText(
              text: "Product ID: 148702", color: greyA2A7, fontSize: 14),
          SizedBox(
            height: 5,
          ),
          TextWidget.poppinsRegularText(
              text: "Style: Standard", color: greyA2A7, fontSize: 14),
          SizedBox(
            height: 20,
          ),
          TextWidget.poppinsSemiBoldText(
              text: "Specifications", color: black4A48, fontSize: 16),
          SizedBox(
            height: 10,
          ),
          Table(
              // Allows to add a border decoration around your table
              children: [
                commonSpecificationRow('Frame Width', '139 mm'),
                commonSpecificationRow('Weight', '20 gm'),
                commonSpecificationRow(
                    'Material', 'TR90 (Flexible Light-Weight)'),
                commonSpecificationRow('Collection', 'BLU Computer Glasses'),
                commonSpecificationRow('Height', '43 mm'),
              ]),
          SizedBox(
            height: 25,
          ),
          Center(
              child: InkWell(
            onTap: () {
              Get.to(SpecificationScreen());
            },
            child: TextWidget.poppinsMediumText(
                text: "SHOW MORE DETAILS", color: appThemeColor, fontSize: 14),
          )),
          SizedBox(
            height: 25,
          ),
        ],
      ),
    );
  }

  Widget ratingReviewView() {
    return Container(
      decoration: BoxDecoration(color: white, boxShadow: [
        BoxShadow(color: black.withOpacity(0.08), blurRadius: 16)
      ]),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 25.0, vertical: 30),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TextWidget.poppinsSemiBoldText(
                    color: black4A48,
                    text: "Reviews and Ratings",
                    fontSize: 16),
                MaterialButton(
                  onPressed: () {
                    Get.to(WriteReviewScreen());
                  },
                  color: appThemeColor,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(5)),
                  child: TextWidget.poppinsMediumText(
                      fontSize: 14, text: "Write A Review", color: white),
                )
              ],
            ),
            SizedBox(
              height: 15,
            ),
            Row(
              children: [
                Expanded(
                  child: Column(
                    children: [
                      TextWidget.poppinsRegularText(
                          fontSize: 12,
                          color: black4A48,
                          text: "Average Rating"),
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 7.0),
                        child: Container(
                          height: 30,
                          width: 65,
                          decoration: BoxDecoration(
                              color: appThemeColor,
                              borderRadius: BorderRadius.circular(5)),
                          alignment: Alignment.center,
                          child: TextWidget.poppinsSemiBoldText(
                              color: white, fontSize: 14, text: "4.5 / 5"),
                        ),
                      ),
                      TextWidget.poppinsRegularText(
                          fontSize: 12,
                          color: greyA2A7,
                          text: "Total 84 Ratings"),
                    ],
                  ),
                ),
                Container(
                  height: 100,
                  width: 1,
                  decoration: BoxDecoration(color: whiteF0F0),
                ),
                Expanded(
                  child: ListView.builder(
                    itemCount: productController.ratingList.length,
                    shrinkWrap: true,
                    padding: EdgeInsets.zero,
                    physics: NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index) => Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        TextWidget.poppinsRegularText(
                            color: black4A48,
                            text: productController.ratingList[index]["star"],
                            fontSize: 12
                        ),
                        SizedBox(
                          width: 5,
                        ),
                        Icon(
                          Icons.star,
                          color: black4A48,
                          size: 8,
                        ),
                        // SizedBox(
                        //   width: 10,
                        // ),
                        LinearPercentIndicator(
                          width: index==0?90:92.0,
                          lineHeight: 5.0,
                          percent: productController.ratingList[index]
                              ["percent"],
                          progressColor: appThemeColor,
                          barRadius: Radius.circular(10),
                        ),
                        TextWidget.poppinsRegularText(
                            color: black4A48,
                            text: productController.ratingList[index]["value"],
                            fontSize: 12),
                      ],
                    ),
                  ),
                )
              ],
            ),
            Divider(
              color: whiteF0F0,
              thickness: 1,
            ),
            ListView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: 5,
              itemBuilder: (context, index) => Padding(
                padding: const EdgeInsets.only(bottom: 8.0),
                child: Column(
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            TextWidget.poppinsMediumText(
                                color: black4A48,
                                text: productController.reviewList[index]
                                    ["name"],
                                fontSize: 12),
                            TextWidget.poppinsMediumText(
                                color: greyA2A7,
                                text: productController.reviewList[index]
                                    ["date"],
                                fontSize: 12),
                          ],
                        ),
                        SizedBox(
                          height: 5,
                        ),
                        Container(
                          height: 20,
                          width: 40,
                          decoration: BoxDecoration(
                              color: appThemeColor,
                              borderRadius: BorderRadius.circular(5)),
                          alignment: Alignment.center,
                          child: TextWidget.poppinsSemiBoldText(
                              color: white,
                              fontSize: 12,
                              text: productController.reviewList[index]
                                  ["rating"]),
                        ),
                        SizedBox(
                          height: 5,
                        ),
                        TextWidget.poppinsRegularText(
                            fontSize: 12,
                            text: productController.reviewList[index]["review"],
                            color: black4A48),
                        TextWidget.poppinsRegularText(
                            fontSize: 12,
                            text: productController.reviewList[index]
                                ["description"],
                            color: greyA2A7),
                        index == 3
                            ? Align(
                                alignment: Alignment.centerRight,
                                child: Padding(
                                  padding: EdgeInsets.only(top: 15),
                                  child: TextWidget.poppinsRegularText(
                                      fontSize: 14,
                                      text: "Read More",
                                      color: appThemeColor),
                                ),
                              )
                            : SizedBox()
                      ],
                    ),
                    SizedBox(
                      height: 15,
                    ),
                    Divider(
                      color: whiteF0F0,
                      thickness: 1,
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(
              height: 10,
            ),
            InkWell(
              onTap: () {
                Get.to(AllReviewScreen());
              },
              child: Center(
                child: TextWidget.poppinsMediumText(
                    text: "SHOW MORE DETAILS",
                    color: appThemeColor,
                    fontSize: 14),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget recentView() {
    return Column(
      children: [
        SizedBox(
          height: 25,
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              TextWidget.poppinsSemiBoldText(
                  text: "Recently Viewed", fontSize: 16, color: black4A48),
              InkWell(
                onTap: () {
                  Get.to(ProductListViewScreen());
                },
                child: TextWidget.poppinsRegularText(
                    color: appThemeColor, fontSize: 14, text: "View All"),
              )
            ],
          ),
        ),
        CommonListView(
          list: productController.recentViewList,
        )
      ],
    );
  }

  Widget viewSimilarView() {
    return Column(
      children: [
        SizedBox(
          height: 25,
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              TextWidget.poppinsSemiBoldText(
                  text: "View Similar", fontSize: 16, color: black4A48),
              InkWell(
                onTap: () {
                  Get.to(ProductListViewScreen());
                },
                child: TextWidget.poppinsRegularText(
                    color: appThemeColor, fontSize: 14, text: "View All"),
              )
            ],
          ),
        ),
        CommonListView(
          list: productController.viewSimilarList,
        ),
        SizedBox(
          height: 120,
        )
      ],
    );
  }

  Widget bottomView() {
    return Container(
      height: 95,
      width: Get.width,
      decoration: BoxDecoration(color: white, boxShadow: [
        BoxShadow(
            color: black.withOpacity(0.10),
            blurRadius: 16,
            offset: Offset(0, -4))
      ]),
      alignment: Alignment.center,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 25.0),
        child: CommonButton(
            text: "Select Lenses",
            onTap: () {
              Get.to(SelectPrescriptionScreen());
            }),
      ),
    );
  }
}
