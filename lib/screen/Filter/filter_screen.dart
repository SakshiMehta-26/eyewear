import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lenskart/constants/colors.dart';
import 'package:lenskart/controller/filter_controller.dart';
import 'package:lenskart/screen/Filter/expansion_widget.dart';
import 'package:lenskart/widgets/common_appbar.dart';
import 'package:lenskart/widgets/common_text_widget.dart';

class FilterScreen extends StatelessWidget {
  final FilterController filterController = Get.put(FilterController());
  final List categoryDataList = [
    "Rings",
    "Bracelets",
    "Cuff Links",
    "Kada",
    "All Men’s Jewellery"
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: white,
      body: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          Column(
            children: [
              CommonAppBar.commonAppBar(text: "Filter + Sort"),
              Expanded(
                child: ListView.builder(
                  padding: EdgeInsets.only(top: 15, bottom: 120),
                  shrinkWrap: true,
                  itemCount: filterController.filterList.length,
                  itemBuilder: (context, index) => Column(
                    children: [
                      ExpansionTileWidget(
                        contentPadding: EdgeInsets.zero,
                        iconColor: black4A48,
                        title: TextWidget.poppinsRegularText(
                            text: filterController.filterList[index]["text"],
                            color: black,
                            fontSize: 16),
                        children: [
                          ListView.builder(
                            padding: EdgeInsets.only(top: 10),
                            itemCount: filterController
                                .filterList[index]["list"].length,
                            physics: NeverScrollableScrollPhysics(),
                            shrinkWrap: true,
                            itemBuilder: (context, index1) => Padding(
                              padding:
                                  const EdgeInsets.only(left: 50, bottom: 10),
                              child: InkWell(
                                onTap: () {
                                  filterController
                                      .filterList[index]["selectedIndex"]
                                      .value = index1;
                                },
                                child: Row(
                                  children: [
                                    Obx(
                                      () => Container(
                                        height: 22,
                                        width: 22,
                                        decoration: BoxDecoration(
                                            shape: BoxShape.circle,
                                            color: white,
                                            border: Border.all(
                                                color: filterController
                                                                    .filterList[
                                                                index]
                                                            ["selectedIndex"] ==
                                                        index1
                                                    ? appThemeColor
                                                    : black4A48,
                                                width: 1.5)),
                                        alignment: Alignment.center,
                                        child:
                                            filterController.filterList[index]
                                                        ["selectedIndex"] ==
                                                    index1
                                                ? Container(
                                                    height: 13,
                                                    width: 13,
                                                    decoration: BoxDecoration(
                                                        color: appThemeColor,
                                                        shape: BoxShape.circle),
                                                  )
                                                : Container(),
                                      ),
                                    ),
                                    SizedBox(
                                      width: 15,
                                    ),
                                    Obx(() => TextWidget.poppinsRegularText(
                                        color:
                                            filterController.filterList[index]
                                                        ["selectedIndex"] ==
                                                    index1
                                                ? appThemeColor
                                                : black4A48,
                                        fontSize: 16,
                                        text: filterController.filterList[index]
                                            ["list"][index1]["text"]))
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      index == 9
                          ? Container()
                          : Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 25.0),
                              child: Divider(
                                color: greyA2A7,
                                thickness: 1,
                              ),
                            ),
                    ],
                  ),
                ),
              ),
            ],
          ),

          ///bottom view
          bottomView()
        ],
      ),
    );
  }

  Widget bottomView() {
    return Container(
        height: 95,
        width: Get.width,
        decoration: BoxDecoration(color: white, boxShadow: [
          BoxShadow(
              color: black.withOpacity(0.10),
              blurRadius: 16,
              offset: Offset(0, -4))
        ]),
        alignment: Alignment.center,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25.0),
          child: Row(
            children: [
              Expanded(
                child: MaterialButton(
                  onPressed: () {},
                  height: 50,
                  color: white,
                  child: TextWidget.poppinsRegularText(
                    color: appThemeColor,
                    text: "Reset",
                    fontSize: 16
                  ),
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                    side: BorderSide(color: appThemeColor,width: 1.5)
                  ),
                ),
              ),
              SizedBox(
                width: 25,
              ),
              Expanded(
                child: MaterialButton(
                  onPressed: () {},
                  height: 50,
                  color: appThemeColor,
                  elevation: 0,
                  child: TextWidget.poppinsRegularText(
                      color: white,
                      text: "Apply",
                      fontSize: 16
                  ),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ],
          ),
        ));
  }
}
