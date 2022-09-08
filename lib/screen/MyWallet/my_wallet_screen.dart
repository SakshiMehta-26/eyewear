import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lenskart/constants/colors.dart';
import 'package:lenskart/screen/Home/home_screen.dart';
import 'package:lenskart/widgets/common_appbar.dart';
import 'package:lenskart/widgets/common_button.dart';
import 'package:lenskart/widgets/common_text_widget.dart';

class MyWalletScreen extends StatelessWidget {
  const MyWalletScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: white,
      body: Column(
        children: [
          ///AppBar view
          CommonAppBar.commonAppBar(text: "My Wallet"),
          SizedBox(
            height: 10,
          ),
          Expanded(
            child: ScrollConfiguration(
              behavior: MyBehavior(),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    ///top widget
                    topWidget(),

                    ///center widget
                    centerWidget(),

                    ///bottom widget
                    bottomWidget()
                  ],
                ),
              ),
            ),
          )
        ],
      ),
    );
  }

  ///top Widget
  Widget topWidget() {
    return Container(
      height: 151,
      width: Get.width,
      decoration: BoxDecoration(color: white, boxShadow: [
        BoxShadow(color: black1010.withOpacity(0.08), blurRadius: 16)
      ]),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          TextWidget.poppinsMediumText(
              color: black4A48, text: "Total Balance", fontSize: 14),
          SizedBox(
            height: 10,
          ),
          TextWidget.poppinsSemiBoldText(
              fontSize: 24, text: "₹ 3000", color: appThemeColor),
          SizedBox(
            height: 10,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextWidget.poppinsMediumText(
                  text: "ES Cash ", color: black4A48, fontSize: 16),
              TextWidget.poppinsMediumText(
                  text: "₹ 0", color: appThemeColor, fontSize: 16),
            ],
          )
        ],
      ),
    );
  }

  ///center widget
  Widget centerWidget() {
    return Padding(
      padding:
          const EdgeInsets.only(top: 10.0, left: 17.5, right: 17.5,),
      child: Container(
        height: 146,
        width: Get.width,
        decoration: BoxDecoration(color: white, boxShadow: [
          BoxShadow(color: black.withOpacity(0.10), blurRadius: 16)
        ]),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            TextWidget.poppinsRegularText(
                text: "Know More About How This Works",
                color: appThemeColor,
                fontSize: 16),
            SizedBox(
              height: 25,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12.0),
              child: CommonButton(
                onTap: () {
                  Get.offAll(HomeScreen());
                },
                text: "Continue Shopping",
              ),
            ),
            SizedBox(
              height: 12,
            )
          ],
        ),
      ),
    );
  }

  ///bottom Widget
  Widget bottomWidget() {
    return Padding(
      padding:
          const EdgeInsets.only(top: 25.0, left: 17, right: 17, bottom: 56),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.only(left: 8),
            child: TextWidget.poppinsSemiBoldText(
                text: "ES Wallet Passbook",
                color: black4A48,
                fontSize: 16
            ),
          ),
          SizedBox(
            height: 25,
          ),
          Container(
            height: 260,
            width: Get.width,
            decoration: BoxDecoration(
              color: white,
              boxShadow: [
                BoxShadow(
                  color: black.withOpacity(0.10),
                  blurRadius: 16
                )
              ],
              borderRadius: BorderRadius.circular(8)
            ),
            alignment: Alignment.center,
            child: TextWidget.poppinsMediumText(
              color: black4A48,
              fontSize: 20,
              text: "No transactions!"
            ),
          )
        ],
      ),
    );
  }
}
