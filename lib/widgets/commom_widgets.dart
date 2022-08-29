import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:lenskart/constants/colors.dart';
import 'package:lenskart/constants/images.dart';
import 'package:lenskart/widgets/common_button.dart';
import 'package:lenskart/widgets/common_text_widget.dart';

commonProductDetailWidget(icon,text,subText)=>Row(
  children: [
    SvgPicture.asset(icon),
    SizedBox(
      width: 15,
    ),
    Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            TextWidget.poppinsMediumText(
                fontSize: 12,
                text: text,
                color: black4A48
            ),
            TextWidget.poppinsMediumText(
                fontSize: 12,
                text: "3 business days",
                color: appThemeColor
            ),
          ],
        ),
        SizedBox(
          height: 5,
        ),
        TextWidget.poppinsMediumText(
            color: greyA2A7,
            text: subText,
            fontSize: 12
        )
      ],
    )
  ],
);

productDetailCommonColumn(text)=> Padding(
  padding: const EdgeInsets.symmetric(horizontal: 20.0),
  child:   Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      TextWidget.poppinsSemiBoldText(
          text: text,
          color: black4A48,
          fontSize: 16
      ),
      SizedBox(
        height: 10,
      ),
      TextWidget.poppinsRegularText(
          text: "Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchanged.",
          fontSize: 14,
          color: black4A48
      )
    ],
  ),
);

commonSpecificationRow(text,text2){
  return TableRow(
      children :[
    Container(
      child: TextWidget.poppinsRegularText(
          color: greyA2A7,
          fontSize: 14,
          text: text
      ),
      padding: EdgeInsets.only(bottom: 10),
    ),
    Container(
      child:  TextWidget.poppinsRegularText(
          color: black4A48,
          fontSize: 14,
          text: text2
      ),
      padding: EdgeInsets.only(bottom: 10),
    )

  ]);
}

lensTypeDialogCommonText(text)=> TextWidget.poppinsLightText(
    text: text,
    color: black4A48,
    fontSize: 16
);

cartCommonRow(text,text2)=>Row(
  mainAxisAlignment: MainAxisAlignment.spaceBetween,
  children: [
    TextWidget.poppinsRegularText(
        text: text,
        color: black4A48,
        fontSize: 14
    ),
    TextWidget.poppinsRegularText(
        text: text2,
        color: black4A48,
        fontSize: 14
    ),
  ],
);

Widget bottomView({text, onTap}) {
  return Container(
    height: 95,
    width: Get.width,
    alignment: Alignment.center,
    decoration: BoxDecoration(color: white, boxShadow: [
      BoxShadow(
          color: black.withOpacity(0.10),
          blurRadius: 16,
          offset: Offset(0, -4)),
    ]),
    child: Padding(
        padding: const EdgeInsets.only(left: 25.0,right: 25,top: 15,bottom: 30),
        child: Row(
          children: [
            MaterialButton(
              onPressed: () {},
              height: 50,
              minWidth: 120,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                  side: BorderSide(
                      color: appThemeColor,
                      width: 1
                  )
              ),
              child: Row(
                children: [
                  SvgPicture.asset(Images.whatsappLogo),
                  TextWidget.poppinsMediumText(
                      fontSize: 16,
                      color: appThemeColor,
                      text: "Help"
                  )
                ],
              ),
            ),
            SizedBox(
              width: 15,
            ),
            Expanded(child: CommonButton(text: text,onTap: onTap,))
          ],
        )),
  );
}