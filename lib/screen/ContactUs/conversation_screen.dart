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
                      Padding(
                        padding: const EdgeInsets.only(bottom: 20.0),
                        child: SvgPicture.asset(Images.contactUsConversationImage),
                      ),
                      SizedBox(
                        width: 15,
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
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
                                TextWidget.poppinsRegularText(
                                  color: black4A48,
                                  fontSize: 12,
                                  text: "Hello! Welcome to Lenskart, India’s largest online eyewear company. I'm Sara, your virtual assistant 😎 How can I help you today?"
                                ),
                                SizedBox(
                                  height: 10,
                                ),
                                commonContainer(text: "Buy Eyewear"),
                                SizedBox(
                                  height: 5,
                                ),
                                commonContainer(text: "Locate Nearby Store"),
                                SizedBox(
                                  height: 5,
                                ),
                                commonContainer(text: "Query about my order"),
                              ],
                            ),
                          ),
                          SizedBox(
                            height: 5,
                          ),
                          TextWidget.poppinsMediumText(
                            text: "3:58 PM",
                            fontSize: 12,
                            color: greyA2A7
                          )
                        ],
                      )
                    ],
                  ),
                ),
                Spacer(),
                Container(
                  height: 75,
                  width: Get.width,
                  color: whiteF1F3,
                  padding: EdgeInsets.only(left: 25),
                  alignment: Alignment.centerLeft,
                  child: TextWidget.poppinsMediumText(
                    color: greyA3A3,
                    fontSize: 14,
                    text: "You cannot type right now"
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

  Widget commonContainer({text}){
    return Container(
      height: 40,
      width: Get.width,
      decoration: BoxDecoration(
          color: white,
          borderRadius: BorderRadius.circular(8)
      ),
      alignment: Alignment.center,
      child: TextWidget.poppinsMediumText(
          color: black4A48,
          text: text,
          fontSize: 12
      ),
    );
  }
}
