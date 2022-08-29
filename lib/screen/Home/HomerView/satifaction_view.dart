import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lenskart/constants/colors.dart';
import 'package:lenskart/controller/home_controller.dart';
import 'package:lenskart/widgets/common_text_widget.dart';

class SatisfactionView extends StatelessWidget {
  final HomeController homeController = Get.find();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: TextWidget.poppinsSemiBoldText(
                color: black4A48,
                fontSize: 16,
                text:
                "Your satisfaction is guaranteed with a 14 day return period",
                textAlign: TextAlign.center),
          ),
          SizedBox(
            height: 35,
          ),
          ListView.builder(
            itemCount: homeController.satisfactionList.length,
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            itemBuilder: (context, index) => Padding(
              padding: const EdgeInsets.only(bottom: 15.0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Image.asset(homeController.satisfactionList[index]["image"],height: 80,width: 80,),
                  SizedBox(
                    width: 20,
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        TextWidget.poppinsMediumText(
                            text: homeController.satisfactionList[index]["text"],
                            fontSize: 16,
                            color: black4A48
                        ),
                        TextWidget.poppinsRegularText(
                            text: homeController.satisfactionList[index]["subText"],
                            color: greyA2A7,
                            fontSize: 14
                        )
                      ],
                    ),
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
