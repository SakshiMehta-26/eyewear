import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:lenskart/constants/colors.dart';
import 'package:lenskart/constants/images.dart';
import 'package:lenskart/widgets/common_text_widget.dart';

class ConversationScreen extends StatelessWidget {
  const ConversationScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: white,
      body: Column(
        children: [
          ///AppBar view
          appBarView(),
          Expanded(
            child: Column(
              children: [
                SizedBox(
                  height: 25,
                ),
                TextWidget.poppinsMediumText(
                  text: "Fri, Aug 5",
                  color: black4A48,
                  fontSize: 12
                ),
                SizedBox(
                  height: 25,
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 25.0),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      SvgPicture.asset(Images.contactUsConversationImage),
                      SizedBox(
                        width: 15,
                      ),
                      Container(
                        height: 250,
                        width: 200,
                        padding: EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: whiteF1F3,
                          borderRadius: BorderRadius.circular(8)
                        ),
                        child: Column(
                          children: [

                          ],
                        ),
                      )
                    ],
                  ),
                )
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget appBarView() {
    return Container(
      width: Get.width,
      decoration: BoxDecoration(color: white, boxShadow: [
        BoxShadow(color: black.withOpacity(0.10), blurRadius: 16)
      ]),
      child: AppBar(
        backgroundColor: white,
        elevation: 0,
        toolbarHeight: 70,
        leading: InkWell(
          onTap: () {
            Get.back();
          },
          child: Icon(
            Icons.arrow_back,
            color: black4A48,
            size: 28,
          ),
        ),
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            SvgPicture.asset(
              Images.lensKartLogo,
              height: 30,
              width: 48,
            ),
            SizedBox(
              width: 15,
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextWidget.poppinsSemiBoldText(
                    color: black4A48, text: "Jarvis", fontSize: 12),
                TextWidget.poppinsRegularText(
                    color: black4A48,
                    text: "I am here to help you!",
                    fontSize: 10)
              ],
            )
          ],
        ),
        centerTitle: true,
      ),
    );
  }
}
