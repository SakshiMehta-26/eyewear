import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:lenskart/constants/colors.dart';
import 'package:lenskart/constants/images.dart';
import 'package:lenskart/screen/Product/prescription_detail_screen.dart';
import 'package:lenskart/widgets/commom_widgets.dart';
import 'package:lenskart/widgets/common_appbar.dart';
import 'package:lenskart/widgets/common_text_widget.dart';

class SelectLensTypeScreen extends StatelessWidget {
  final List<Map> lensTypeList = [
    {
      "text": "Premium Anti-Glare Lenses",
      "description":
          "Scratch-resistant, anti-reflective lenses with anti-glare coating on both sides of the lens.",
      "price": "Included"
    },
    {
      "text": "BLU Essential Lenses",
      "description":
          "Blu filtering lenses with UV resistance to protect your eyes from harmful rays of digital devices.",
      "price": "₹ 1000"
    },
    {
      "text": "BLU Thin Lenses",
      "description":
          "Thin Blu lenses with multiple coatings and thickness optimised for your power. index varies from 1.6 - 1.74",
      "price": "₹ 2000"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: white,
      body: Column(
        children: [
          CommonAppBar.commonAppBar(text: "Select a lens type"),
          SizedBox(
            height: 15,
          ),
          Expanded(
            child: ListView.builder(
              itemCount: lensTypeList.length,
              shrinkWrap: true,
              padding: EdgeInsets.zero,
              itemBuilder: (context, index) => Padding(
                padding: const EdgeInsets.only(bottom: 15.0),
                child: InkWell(
                  onTap: () {
                    Get.to(PrescriptionDetailScreen());
                  },
                  child: Container(
                    decoration: BoxDecoration(color: white, boxShadow: [
                      BoxShadow(
                          color: black1010.withOpacity(0.08), blurRadius: 16),
                    ]),
                    padding: EdgeInsets.symmetric(vertical: 50, horizontal: 50),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            TextWidget.poppinsSemiBoldText(
                                color: black4A48,
                                text: lensTypeList[index]["text"],
                                fontSize: 16),
                            SizedBox(
                              width: 10,
                            ),
                            InkWell(
                                onTap: () {
                                  ///dialog
                                  dialog();
                                },
                                child: SvgPicture.asset(Images.circleWavyWarning))
                          ],
                        ),
                        SizedBox(
                          height: 10,
                        ),
                        TextWidget.poppinsRegularText(
                            fontSize: 12,
                            text: lensTypeList[index]["description"],
                            color: greyA2A7,
                            textAlign: TextAlign.center),
                        Padding(
                          padding: EdgeInsets.only(top: 10),
                          child: TextWidget.poppinsRegularText(
                            fontSize: 14,
                            text: lensTypeList[index]["price"],
                            color: black4A48,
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

  dialog() {
    Get.defaultDialog(
        content: Padding(
          padding: const EdgeInsets.symmetric(vertical: 20.0,horizontal: 10),
          child: Column(
            children: [
              TextWidget.poppinsSemiBoldText(
                  text: "Premium Anti-Glare Lenses",
                  color: black4A48,
                  fontSize: 18),
              SizedBox(
                height: 15,
              ),
              lensTypeDialogCommonText("Anti-Glare Coating On Both Sides"),
              SizedBox(
                height: 15,
              ),
              lensTypeDialogCommonText("Lightweight & Durable"),
              SizedBox(
                height: 15,
              ),
              lensTypeDialogCommonText("6 Months Warranty"),
              SizedBox(
                height: 15,
              ),
              lensTypeDialogCommonText("Crack Resistant"),
              SizedBox(
                height: 15,
              ),
              InkWell(
                onTap: (){
                  Get.back();
                },
                child: Text(
                  "Close",
                  style: TextStyle(
                    fontSize: 16,
                    color: appThemeColor,
                    fontFamily: poppinsMediumFont,
                    decoration: TextDecoration.underline
                  ),
                ),
              )
            ],
          ),
        ),
        backgroundColor: white,
        title: "",
        titlePadding: EdgeInsets.zero,
        contentPadding: EdgeInsets.zero);
  }
}
