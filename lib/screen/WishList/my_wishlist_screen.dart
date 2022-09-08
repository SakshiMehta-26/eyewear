import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:lenskart/constants/colors.dart';
import 'package:lenskart/constants/images.dart';
import 'package:lenskart/widgets/common_appbar.dart';
import 'package:lenskart/widgets/common_button.dart';
import 'package:lenskart/widgets/common_text_widget.dart';

class WishListScreen extends StatelessWidget {
  const WishListScreen({Key? key}) : super(key: key);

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
              CommonAppBar.commonAppBar(text: "My Wishlist"),
              Expanded(
                child: Column(
                  children: [
                    productView(),
                    productView(),
                  ],
                ),
              )
            ],
          ),

          ///bottom view
          bottomWidget()
        ],
      ),
    );
  }

  Widget bottomWidget() {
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
        padding:
            const EdgeInsets.only(left: 25.0, right: 25, top: 15, bottom: 30),
        child: Row(
          children: [
            MaterialButton(
              onPressed: () {},
              height: 50,
              minWidth: 120,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                  side: BorderSide(color: appThemeColor, width: 1)),
              child: Row(
                children: [
                  SvgPicture.asset(Images.whatsappLogo),
                  TextWidget.poppinsMediumText(
                      fontSize: 16, color: appThemeColor, text: "Chat")
                ],
              ),
            ),
            SizedBox(
              width: 15,
            ),
            Expanded(
              child: CommonButton(
                text: "Clear List",
                onTap: () {
                  Get.back();
                },
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget productView() {
    return Container(
      decoration: BoxDecoration(color: white, boxShadow: [
        BoxShadow(color: black1010.withOpacity(0.08), blurRadius: 16)
      ]),
      padding: EdgeInsets.symmetric(horizontal: 30, vertical: 25),
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextWidget.poppinsSemiBoldText(
                  color: black4A48, text: "Eyeshades Blu", fontSize: 16),
              SizedBox(
                height: 5,
              ),
              Row(
                children: [
                  TextWidget.poppinsSemiBoldText(
                      text: "₹ 3000 ", fontSize: 16, color: black4A48),
                  TextWidget.poppinsSemiBoldText(
                      color: white9F9F, fontSize: 12, text: "₹ 3665 "),
                  TextWidget.poppinsSemiBoldText(
                      text: "70%off", fontSize: 16, color: appThemeColor)
                ],
              ),
              TextWidget.poppinsRegularText(
                  text: "Tortoise Full Rim Wayfarer",
                  fontSize: 12,
                  color: black4A48),
              TextWidget.poppinsRegularText(
                  text: "Frame Width: 139 mm", fontSize: 12, color: greyA2A7),
              TextWidget.poppinsRegularText(
                  text: "Frame Size: Wide", fontSize: 12, color: greyA2A7),
              SizedBox(
                height: 15,
              ),
              Row(
                children: [
                  TextWidget.poppinsRegularText(
                      text: "Good | 83 ratings",
                      fontSize: 12,
                      color: black4A48),
                  SizedBox(
                    width: 15,
                  ),
                  Container(
                    height: 20,
                    width: 40,
                    decoration: BoxDecoration(
                        color: appThemeColor,
                        borderRadius: BorderRadius.circular(5)),
                    alignment: Alignment.center,
                    child: TextWidget.poppinsSemiBoldText(
                        color: white, fontSize: 12, text: "4.0"),
                  ),
                ],
              )
            ],
          ),
          Spacer(),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Icon(Icons.favorite,color: pinkE012,),
              SizedBox(
                height: 30,
              ),
              Image.asset(
                Images.recommendedListImage5,
                width: 120,
              ),
              SizedBox(
                height: 30,
              ),
              SvgPicture.asset(Images.deleteIcon)
            ],
          ),
        ],
      ),
    );
  }
}
