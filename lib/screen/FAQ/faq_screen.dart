import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lenskart/constants/colors.dart';
import 'package:lenskart/constants/images.dart';
import 'package:lenskart/controller/cart_controller.dart';
import 'package:lenskart/widgets/common_appbar.dart';
import 'package:lenskart/widgets/common_button.dart';
import 'package:lenskart/widgets/common_text_widget.dart';

class FaqScreen extends StatelessWidget {
  final FaqController faqController = Get.put(FaqController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: white,
      body: Column(
        children: [
          ///AppBar view
          CommonAppBar.commonAppBar(text: "FAQ"),
          Expanded(
            child: ScrollConfiguration(
              behavior: MyBehavior(),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Image.asset(
                      Images.faqBannerImage,
                      height: 77,
                      width: Get.width,
                    ),
                    ListView.builder(
                      itemCount: faqController.faqList.length,
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      padding: EdgeInsets.only(left: 25,right: 25,top:20),
                      itemBuilder: (context, index) => Padding(
                        padding: const EdgeInsets.only(bottom: 15.0),
                        child: Column(
                          children: [
                            TextWidget.poppinsSemiBoldText(
                              color: black4A48,
                              fontSize: 16,
                              text: faqController.faqList[index]["question"]
                            ),
                            SizedBox(
                              height: 10,
                            ),
                            TextWidget.poppinsRegularText(
                              text: faqController.faqList[index]["answer"]
                            )
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
