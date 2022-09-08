import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lenskart/constants/colors.dart';
import 'package:lenskart/controller/save_power_controller.dart';
import 'package:lenskart/screen/Home/home_screen.dart';
import 'package:lenskart/widgets/commom_widgets.dart';
import 'package:lenskart/widgets/common_appbar.dart';
import 'package:lenskart/widgets/common_button.dart';
import 'package:lenskart/widgets/common_text_widget.dart';

class SavedPowerScreen extends StatelessWidget {
  final SavePowerController savePowerController =
      Get.put(SavePowerController());

  final List powerList = ["Yes", "No"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: white,
      body: Column(
        children: [
          ///AppBar view
          CommonAppBar.commonAppBar(text: "Saved Power"),
          SizedBox(
            height: 10,
          ),
          Expanded(
            child: Column(
              children: [
                Container(
                  width: Get.width,
                  padding: EdgeInsets.symmetric(vertical: 20, horizontal: 20),
                  decoration: BoxDecoration(color: white, boxShadow: [
                    BoxShadow(
                        color: black1010.withOpacity(0.08), blurRadius: 16)
                  ]),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            TextWidget.poppinsMediumText(
                                color: black4A48,
                                text: "        ",
                                fontSize: 12),
                            TextWidget.poppinsMediumText(
                                color: black4A48,
                                text: "Sphere(SPH)",
                                fontSize: 12),
                            TextWidget.poppinsMediumText(
                                color: black4A48,
                                text: "Cylinder(CYL)",
                                fontSize: 12),
                            TextWidget.poppinsMediumText(
                                color: black4A48,
                                text: "Axis(AXI)",
                                fontSize: 12)
                          ],
                        ),
                      ),
                      SizedBox(
                        height: 16,
                      ),
                      commonSavePowerRow(text: "OD (Right)", number: "-1.00"),
                      SizedBox(
                        height: 13,
                      ),
                      commonSavePowerRow(text: "OS (Left)   ", number: "-2.25"),
                      SizedBox(
                        height: 20,
                      ),
                      Row(
                        children: [
                          TextWidget.poppinsMediumText(
                              text: "Click here ",
                              fontSize: 12,
                              color: appThemeColor),
                          TextWidget.poppinsMediumText(
                              text: "for zero power with anti-glare coating.",
                              fontSize: 12,
                              color: black4A48)
                        ],
                      ),
                      SizedBox(
                        height: 15,
                      ),
                      Divider(
                        color: greyC3C3,
                      ),
                      SizedBox(
                        height: 15,
                      ),
                      TextWidget.poppinsSemiBoldText(
                          color: black4A48,
                          fontSize: 12,
                          text: "Do you have a Bifocal Power?"),
                      SizedBox(
                        height: 15,
                      ),
                      SizedBox(
                        height: 25,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: powerList.length,
                          itemBuilder: (context, index) => Padding(
                            padding: const EdgeInsets.only(right: 15.0),
                            child: Obx(
                              () => InkWell(
                                onTap: () {
                                  savePowerController.selectedIndex.value =
                                      index;
                                },
                                child: Row(
                                  children: [
                                    Container(
                                      height: 25,
                                      width: 25,
                                      decoration: BoxDecoration(
                                          color: white,
                                          shape: BoxShape.circle,
                                          border: Border.all(
                                              color: savePowerController
                                                          .selectedIndex
                                                          .value ==
                                                      index
                                                  ? appThemeColor
                                                  : greyA2A7)),
                                      alignment: Alignment.center,
                                      child: Container(
                                        height: 13,
                                        width: 13,
                                        decoration: BoxDecoration(
                                            color: savePowerController
                                                        .selectedIndex.value ==
                                                    index
                                                ? appThemeColor
                                                : greyA2A7,
                                            shape: BoxShape.circle),
                                      ),
                                    ),
                                    SizedBox(
                                      width: 10,
                                    ),
                                    TextWidget.poppinsMediumText(
                                      color: black4A48,
                                      text: powerList[index],
                                      fontSize: 18,
                                    )
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(
                        height: 25,
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 25.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            TextWidget.poppinsMediumText(
                                color: black4A48,
                                text: "        ",
                                fontSize: 12),
                            TextWidget.poppinsMediumText(
                                color: black4A48,
                                text: "Additional",
                                fontSize: 12),
                            TextWidget.poppinsMediumText(
                                color: black4A48,
                                text: "Pupillary",
                                fontSize: 12),
                            Container()
                          ],
                        ),
                      ),
                      SizedBox(
                        height: 15,
                      ),
                      commonSavePowerRow2(text: "OD (Right)",number: "-1.00"),
                      SizedBox(
                        height: 13,
                      ),
                      commonSavePowerRow2(text: "OS (Left)   ",number: "-2.25"),
                    ],
                  ),
                ),
                Spacer(),
                Padding(
                  padding: const EdgeInsets.only(left: 25.0,right: 25.0,bottom: 65),
                  child: CommonButton(
                    onTap: (){
                      Get.offAll(HomeScreen());
                    },
                    text: "SAVE",
                  ),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
