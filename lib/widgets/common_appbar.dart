import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:lenskart/constants/colors.dart';
import 'package:lenskart/constants/images.dart';
import 'package:lenskart/screen/Profile/profile_screen.dart';
import 'package:lenskart/widgets/common_text_widget.dart';

class CommonAppBar {
  static commonHomeAppbar({onTap}) => Container(
        width: Get.width,
        decoration: BoxDecoration(color: white, boxShadow: [
          BoxShadow(
              color: black.withOpacity(0.10),
              blurRadius: 16,
              offset: Offset(0, 0))
        ]),
        child: AppBar(
          backgroundColor: white,
          elevation: 0,
          leading: Padding(
            padding: const EdgeInsets.all(12.0),
            child: InkWell(onTap:onTap, child: SvgPicture.asset(Images.menu)),
          ),
          centerTitle: true,
          title: SvgPicture.asset(Images.eyeShades),
          actions: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: InkWell(
                onTap: () {
                  Get.to(ProfileScreen());
                },
                child: Image.asset(Images.homeProfileImage),
              ),
            )
          ],
        ),
      );

  static commonAppBar({text}) => Container(
        width: Get.width,
        decoration: BoxDecoration(color: white, boxShadow: [
          BoxShadow(
              color: black.withOpacity(0.10),
              blurRadius: 16,
              offset: Offset(0, 0))
        ]),
        child: AppBar(
          backgroundColor: white,
          elevation: 0,
          leading: InkWell(
            onTap: () {
              Get.back();
            },
            child: Icon(
              Icons.arrow_back,
              color: black4A48,
              size: 28,
            ),
          ),
          centerTitle: true,
          title: TextWidget.poppinsSemiBoldText(
            text: text,
            fontSize: 18,
            color: black4A48
          ),
        ),
      );

/*AppBar(
    backgroundColor: white,
    elevation: 1.5,
    leading: Padding(
      padding: const EdgeInsets.all(12.0),
      child: InkWell(onTap: () {}, child: SvgPicture.asset(Images.menu)),
    ),
    centerTitle: true,
    title: SvgPicture.asset(Images.eyeShades),
    actions: [
      Padding(
        padding: const EdgeInsets.all(8.0),
        child: InkWell(
          onTap: (){},
          child: Image.asset(Images.homeProfileImage),
        ),
      )
    ],
  );*/
}
