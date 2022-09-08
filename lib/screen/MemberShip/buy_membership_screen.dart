import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lenskart/constants/colors.dart';
import 'package:lenskart/constants/images.dart';
import 'package:lenskart/controller/product_controller.dart';
import 'package:lenskart/screen/Product/specification_screen.dart';
import 'package:lenskart/screen/Review/all_review_screen.dart';
import 'package:lenskart/screen/Review/write_review_screen.dart';
import 'package:lenskart/widgets/commom_widgets.dart';
import 'package:lenskart/widgets/common_appbar.dart';
import 'package:lenskart/widgets/common_button.dart';
import 'package:lenskart/widgets/common_text_widget.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';

class BuyMemberShipScreen extends StatelessWidget {
  final ProductController productController = Get.put(ProductController());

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
              CommonAppBar.commonAppBar(text: "Buy Membership"),
              Expanded(
                child: ScrollConfiguration(
                  behavior: MyBehavior(),
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        ///top Image view
                        topImageView(),
                        ///productDetail view
                        productDetailView(),
                        ///banner view
                        bannerView(),
                        ///delivery options view
                        checkDeliveryOptionView(),
                        ///Image view
                        imageView(),
                        ///about product view
                        aboutProductView(),
                        ///Rating view
                        ratingReviewView(),
                        SizedBox(
                          height: 120,
                        )
                      ],
                    ),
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

  Widget topImageView(){
    return Image.asset(
      Images.lenskartGoldMembershipImage,
      width: Get.width,
      fit: BoxFit.cover,
    );
  }

  Widget productDetailView(){
    return Padding(
      padding: const EdgeInsets.only(left: 25.0,right: 25.0,top: 20,bottom: 25),
      child: Stack(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextWidget.poppinsSemiBoldText(
                      text: "Eyeshades Blu", fontSize: 18, color: black4A48),
                ],
              ),
              SizedBox(
                height: 5,
              ),
              TextWidget.poppinsRegularText(
                  text: "Tortoise Full Rim Wayfarer",
                  color: black4A48,
                  fontSize: 14),
              SizedBox(
                height: 5,
              ),
              TextWidget.poppinsRegularText(
                  text: "₹ 600",
                  color: appThemeColor,
                  fontSize: 14),
            ],
          ),
          Positioned(
            right: 0,
            top: 10,
            child: Column(
              children: [
                TextWidget.poppinsRegularText(
                    text: "12199 bought",
                    color: appThemeColor,
                    fontSize: 14),
                SizedBox(
                  height: 10,
                ),
                Row(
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
              ],
            ),
          )
        ],
      ),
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
      padding: const EdgeInsets.only(left: 25.0,right: 25,top: 20,bottom: 25),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextWidget.poppinsSemiBoldText(
              color: black4A48, fontSize: 18, text: "Check Delivery Options"),
          SizedBox(
            height: 18,
          ),
          Container(
            height: 50,
            width: Get.width,
            decoration: BoxDecoration(
                color: white,
                borderRadius: BorderRadius.circular(10),
                boxShadow: [
                  BoxShadow(color: black1010.withOpacity(0.10), blurRadius: 16)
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
        ],
      ),
    );
  }

  Widget imageView(){
    return  Image.asset(
      Images.eyeShadeMembershipImage,
      width: Get.width,
      fit: BoxFit.cover,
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
              text: "One Year Gold Membership", color: greyA2A7, fontSize: 14),
          SizedBox(
            height: 5,
          ),
          TextWidget.poppinsRegularText(
              text: "Product ID: 148702", color: greyA2A7, fontSize: 14),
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
                commonSpecificationRow('Model No.', 'Lenskart Gold Membership'),
                commonSpecificationRow('Gender', 'Unisex'),
                commonSpecificationRow(
                    'Condition', 'New'),
                commonSpecificationRow('Brand Name', 'LK Gold'),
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
        padding: const EdgeInsets.symmetric(horizontal: 25.0,vertical: 30),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TextWidget.poppinsSemiBoldText(
                    color: black4A48, text: "Reviews and Ratings", fontSize: 16),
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
                          fontSize: 12, color: black4A48, text: "Average Rating"),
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
                          fontSize: 12, color: greyA2A7, text: "Total 84 Ratings"),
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
                        SizedBox(
                          width: 20,
                        ),
                        TextWidget.poppinsRegularText(
                            color: black4A48,
                            text: productController.ratingList[index]["star"],
                            fontSize: 12
                        ),
                        SizedBox(
                          width: 5,
                        ),
                        Icon(Icons.star,color: black4A48,size: 8,),
                        SizedBox(
                          width: 10,
                        ),
                        Expanded(
                          child: LinearPercentIndicator(
                            lineHeight: 5.0,
                            padding: EdgeInsets.zero,
                            percent: productController.ratingList[index]["percent"],
                            progressColor: appThemeColor,
                            barRadius: Radius.circular(10),
                          ),
                        ),
                        SizedBox(
                          width: 10,
                        ),
                        TextWidget.poppinsRegularText(
                            color: black4A48,
                            text: productController.ratingList[index]["value"],
                            fontSize: 12
                        ),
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
                                text: productController.reviewList[index]["name"],
                                fontSize: 12),
                            TextWidget.poppinsMediumText(
                                color: greyA2A7,
                                text: productController.reviewList[index]["date"],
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
                        index==3? Align(
                          alignment: Alignment.centerRight,
                          child: Padding(padding: EdgeInsets.only(top: 15),child: TextWidget.poppinsRegularText(
                              fontSize: 14,
                              text: "Read More",
                              color: appThemeColor),),
                        ):SizedBox()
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
              onTap: (){
                Get.to(AllReviewScreen());
              },
              child:  Center(
                child: TextWidget.poppinsMediumText(
                    text: "SHOW MORE DETAILS", color: appThemeColor, fontSize: 14),
              ),
            )

          ],
        ),
      ),
    );
  }

  Widget bottomView() {
    return Container(
      height: 95,
      width: Get.width,
      alignment: Alignment.center,
      decoration: BoxDecoration(color: white, boxShadow: [
        BoxShadow(
            color: black.withOpacity(0.10),
            blurRadius: 16,
            offset: Offset(0, -4)),
      ]),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 25.0),
        child: CommonButton(
          onTap: () {

          },
          text: "Select Lenses",
        ),
      ),
    );
  }
}
