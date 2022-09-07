import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lenskart/constants/colors.dart';
import 'package:lenskart/widgets/commom_widgets.dart';
import 'package:lenskart/widgets/common_appbar.dart';
import 'package:lenskart/widgets/common_text_widget.dart';

class AboutUsScreen extends StatelessWidget {
  const AboutUsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: white,
      body: Column(
        children: [
          ///AppBar view
          CommonAppBar.commonAppBar(text: "About Us"),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: 20,
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 25, vertical: 20),
                  width: Get.width,
                  decoration: BoxDecoration(color: white, boxShadow: [
                    BoxShadow(
                        color: black1010.withOpacity(0.08), blurRadius: 16)
                  ]),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      commonAboutUsScreenColumn(
                          text: "Reset App Settings",
                          text2:
                              "Clear app preferences and restore to a clean state. All user & preferences will be lost"),
                      SizedBox(
                        height: 25,
                      ),
                      commonAboutUsScreenColumn(
                          text: "Reset App Firebase config",
                          text2: "Clear and refresh your firebase configs"),
                      SizedBox(
                        height: 25,
                      ),
                      commonAboutUsScreenColumn(
                          text: "Image Quality", text2: "Optimized"),
                      SizedBox(
                        height: 25,
                      ),
                      commonAboutUsScreenColumn(
                          text: "Store Salesman Flow",
                          text2: "Only For Eyeshades Employees"),
                    ],
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(left: 25,top: 25),
                  child: TextWidget.poppinsSemiBoldText(
                      text: "About App",
                      color: black4A48,
                      fontSize: 16
                  ),
                ),
                SizedBox(
                  height: 25,
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 25, vertical: 20),
                  width: Get.width,
                  decoration: BoxDecoration(color: white, boxShadow: [
                    BoxShadow(
                        color: black1010.withOpacity(0.08), blurRadius: 16)
                  ]),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      commonAboutUsScreenColumn(
                          text: "Eyeshades",
                          text2:
                          "@2017"),
                      SizedBox(
                        height: 25,
                      ),
                      commonAboutUsScreenColumn(
                          text: "Version",
                          text2: "3.6.1-220726001"),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
