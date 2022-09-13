import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lenskart/constants/colors.dart';
import 'package:lenskart/controller/product_controller.dart';
import 'package:lenskart/screen/Review/write_review_screen.dart';
import 'package:lenskart/widgets/common_appbar.dart';
import 'package:lenskart/widgets/common_button.dart';
import 'package:lenskart/widgets/common_text_widget.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';

class AllReviewScreen extends StatelessWidget {
  final ProductController productController = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: white,
      body: Column(
        children: [
          CommonAppBar.commonAppBar(text: "All Reviews"),
          Expanded(
            child: ScrollConfiguration(
              behavior: MyBehavior(),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    SizedBox(
                      height: 30,
                    ),
                    ratingReviewView()
                  ],
                ),
              ),
            ),
          )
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
              itemCount: productController.reviewList.length,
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
          ],
        ),
      ),
    );
  }
}
