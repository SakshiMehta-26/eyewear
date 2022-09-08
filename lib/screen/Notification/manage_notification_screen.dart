import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:lenskart/constants/colors.dart';
import 'package:lenskart/constants/images.dart';
import 'package:lenskart/screen/Home/home_screen.dart';
import 'package:lenskart/screen/Profile/profile_screen.dart';
import 'package:lenskart/widgets/common_appbar.dart';
import 'package:lenskart/widgets/common_button.dart';
import 'package:lenskart/widgets/common_text_widget.dart';

class ManageNotificationScreen extends StatefulWidget {
  @override
  State<ManageNotificationScreen> createState() => _ManageNotificationScreenState();
}

class _ManageNotificationScreenState extends State<ManageNotificationScreen> {
  final List<Map> notificationList = [
    {
      "image": Images.whatsappLogo,
      "text": "Whatsapp Notifications",
      "isSwitch": false
    },
    {"image": Images.smsIcon, "text": "SMS Notification", "isSwitch": false},
    {"image": Images.bell, "text": "Push Notification", "isSwitch": false},
    {"image": Images.mailIcon, "text": "Email Notification", "isSwitch": false},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: white,
      body: Column(
        children: [
          ///AppBar view
          CommonAppBar.commonAppBar(text: "Manage Notification"),
          Expanded(
            child: Column(
              children: [
                ListView.builder(
                  itemBuilder: (context, index) => Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8.0),
                        child: Row(
                          children: [
                            SvgPicture.asset(notificationList[index]["image"]),
                            SizedBox(
                              width: 18,
                            ),
                            TextWidget.poppinsMediumText(
                              text: notificationList[index]["text"],
                              color: black4A48,
                              fontSize: 16
                            ),
                            Spacer(),
                            Transform.scale(
                                scale: 0.6,
                                alignment: Alignment.centerRight,
                                child: CupertinoSwitch(
                                  value: notificationList[index]["isSwitch"],
                                  activeColor: appThemeColor,
                                  onChanged: (val) {
                                    setState((){
                                      notificationList[index]["isSwitch"] = val;
                                    });

                                  },
                                ),
                              ),
                          ],
                        ),
                      ),
                      index==3?Container():Divider(
                        color:  greyC3C3,
                      )
                    ],
                  ),
                  itemCount: notificationList.length,
                  shrinkWrap: true,
                  padding: EdgeInsets.only(top: 30,left: 25,right: 25),
                ),
                Spacer(),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 25.0),
                  child: CommonButton(
                    onTap: (){
                      Get.back();
                    },
                    text: "SAVE",
                  ),
                ),
                SizedBox(
                  height: 60,
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}
