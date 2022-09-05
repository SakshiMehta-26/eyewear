import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lenskart/constants/colors.dart';
import 'package:lenskart/constants/images.dart';
import 'package:lenskart/widgets/common_appbar.dart';
import 'package:lenskart/widgets/common_button.dart';
import 'package:lenskart/widgets/common_text_widget.dart';

class NotificationScreen extends StatelessWidget {
  final List<Map> notificationList = [
    {
      "image": Images.notificationBannerImage1,
      "title": "Eyeglasses? Sunglasses? Both!",
      "description":
          "Eyeglasses that change to sunglasses. Go check out Hooper Switch @ 2 for ₹2600",
      "time": "14 hours ago"
    },
    {
      "image": Images.notificationBannerImage2,
      "title": "Looking for a Silver Lining?",
      "description":
          "These technicolor metallic by Lenskart are your answer! introducing the new Vincent Chase GRADIENT.",
      "time": "14 hours ago"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: white,
      body: Column(
        children: [
          ///AppBar view
          CommonAppBar.commonAppBar(text: "Notifications"),
          Expanded(
            child: ScrollConfiguration(
              behavior: MyBehavior(),
              child: ListView.builder(
                itemCount: notificationList.length,
                padding: EdgeInsets.zero,
                itemBuilder: (context, index) => Padding(
                  padding: const EdgeInsets.only(bottom: 15.0),
                  child: Container(
                    decoration: BoxDecoration(
                      color: white,
                      boxShadow: [
                        BoxShadow(
                          color: black1010.withOpacity(0.08),
                          blurRadius: 16,
                        )
                      ]
                    ),
                    child: Column(
                      children: [
                        Image.asset(notificationList[index]["image"],width: Get.width,height: index==1?212:250,fit: BoxFit.fill,),
                        SizedBox(
                          height: 15,
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 25.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              TextWidget.poppinsSemiBoldText(
                                color: black4A48,
                                text: notificationList[index]["title"],
                                fontSize: 14
                              ),
                              SizedBox(
                                height: 8,
                              ),
                              TextWidget.poppinsMediumText(
                                fontSize: 14,
                                text: notificationList[index]["description"],
                                color: black4A48
                              ),
                              SizedBox(
                                height: 17,
                              ),
                              Align(
                                alignment: Alignment.topRight,
                                child: TextWidget.poppinsMediumText(
                                  fontSize: 14,
                                  text: notificationList[index]["time"],
                                  color: black4A48,
                                ),
                              ),
                              SizedBox(
                                height: 15,
                              ),
                            ],
                          ),
                        )
                      ],
                    ),
                  ),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
