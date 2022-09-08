import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lenskart/constants/colors.dart';
import 'package:lenskart/constants/images.dart';
import 'package:lenskart/widgets/common_button.dart';
import 'package:lenskart/widgets/common_text_widget.dart';

class NearByStoreView extends StatelessWidget {
  const NearByStoreView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: Get.width,
      decoration: BoxDecoration(color: white, boxShadow: [
        BoxShadow(
            color: black.withOpacity(0.10),
            blurRadius: 16,
            offset: Offset(0, 4))
      ]),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 15),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TextWidget.poppinsSemiBoldText(
                    text: "Visit Nearby Store", color: black4A48, fontSize: 16),
                TextWidget.poppinsRegularText(
                    text: 'View All', fontSize: 14, color: appThemeColor)
              ],
            ),
            SizedBox(
              height: 20,
            ),
            Row(
              children: [
                TextWidget.poppinsRegularText(
                    text: 'Hrirambapa Nagar', fontSize: 14, color: black4A48),
                TextWidget.poppinsRegularText(
                    text: " 2.75 Km away", color: appThemeColor, fontSize: 14),
              ],
            ),
            SizedBox(
              height: 5,
            ),
            TextWidget.poppinsRegularText(
                color: greyA2A7,
                fontSize: 14,
                text:
                "Shop No 53, Hrirambapa Nagar, Varachha Main Road, Near HP Petrol Pump"),
            SizedBox(
              height: 15,
            ),
            Image.asset(
              Images.lenskartShopImage,
              height: 221,
              width: Get.width,
              fit: BoxFit.fill,
            ),
            SizedBox(
              height: 15,
            ),
            CommonButton(
              onTap: () {},
              text: "Directions".toUpperCase(),
            )
          ],
        ),
      ),
    );
  }
}
