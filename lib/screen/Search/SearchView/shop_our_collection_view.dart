import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lenskart/constants/colors.dart';
import 'package:lenskart/constants/images.dart';
import 'package:lenskart/screen/Product/product_listview_screen.dart';
import 'package:lenskart/widgets/commom_widgets.dart';
import 'package:lenskart/widgets/common_text_widget.dart';

class ShopOreCollectionView extends StatelessWidget {

  commonContainer(image,text,color)=>Expanded(
    child: InkWell(
      onTap: (){
        bottomSheet();
      },
      child: Container(
        height: 100,
        decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(8)),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              image,
              height: 35,
              width: 60,
            ),
            SizedBox(
              height: 9,
            ),
            TextWidget.poppinsMediumText(
                color: black4A48, text: text, fontSize: 9)
          ],
        ),
      ),
    ),
  );

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(left: 25),
          child: TextWidget.poppinsSemiBoldText(
              text: "Shop Our Collections", color: black4A48, fontSize: 16),
        ),
        SizedBox(
          height: 20,
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25.0),
          child: Row(
            children: [
              commonContainer(Images.eyeGlassesPng, "Reading glasses",lightPurpleEBE9),
              SizedBox(
                width: 12,
              ),
              commonContainer(Images.sportGlasses, "Sports Glasses",lightBrownF2EE),
              SizedBox(
                width: 12,
              ),
              commonContainer(Images.swimingGlasses, "Swimming Glasses",lightPinkF6F1),
            ],
          ),
        ),
        SizedBox(
          height: 30,
        ),
      ],
    );
  }
}
