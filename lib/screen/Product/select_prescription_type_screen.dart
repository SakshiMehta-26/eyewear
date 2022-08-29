import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lenskart/constants/colors.dart';
import 'package:lenskart/screen/Product/select_lens_type_screen.dart';
import 'package:lenskart/widgets/common_appbar.dart';
import 'package:lenskart/widgets/common_text_widget.dart';

class SelectPrescriptionScreen extends StatelessWidget {
  final List<Map> prescriptionList = [
    {
      "text": "Single Vision",
      "description":
          "Corrects one field of vision (Near, Intermediate,or Distance)"
    },
    {
      "text": "Zero Power",
      "description":
          "Offers style and protection from harmful digital rays with Blu coating, but no vision correction"
    },
    {
      "text": "Progressive or Bifocal",
      "description":
          "Corrects near, intermediate, or distance fields of vision in one lens so you don’t have to switch between multiple paire"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: white,
      body: Column(
        children: [
          CommonAppBar.commonAppBar(text: "Select Prescription type"),
          SizedBox(
            height: 15,
          ),
          Expanded(
            child: ListView.builder(
              itemCount: prescriptionList.length,
              shrinkWrap: true,
              padding: EdgeInsets.zero,
              itemBuilder: (context, index) => Padding(
                padding: const EdgeInsets.only(bottom: 15.0),
                child: InkWell(
                  onTap: () {
                    Get.to(SelectLensTypeScreen());
                  },
                  child: Container(
                    decoration: BoxDecoration(color: white, boxShadow: [
                      BoxShadow(
                          color: black1010.withOpacity(0.08), blurRadius: 16),
                    ]),
                    padding: EdgeInsets.symmetric(vertical: 50, horizontal: 50),
                    child: Column(
                      children: [
                        TextWidget.poppinsSemiBoldText(
                            color: black4A48,
                            text: prescriptionList[index]["text"],
                            fontSize: 16),
                        SizedBox(
                          height: 10,
                        ),
                        TextWidget.poppinsRegularText(
                            fontSize: 12,
                            text: prescriptionList[index]["description"],
                            color: greyA2A7,
                            textAlign: TextAlign.center),
                        index == 1
                            ? Padding(
                                padding: EdgeInsets.only(top: 10),
                                child: TextWidget.poppinsMediumText(
                                  fontSize: 12,
                                  text: "Get flat Rs.1000* off on cart!",
                                  color: appThemeColor,
                                ),
                              )
                            : SizedBox()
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
