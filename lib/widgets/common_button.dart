import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lenskart/constants/colors.dart';
import 'package:lenskart/widgets/common_text_widget.dart';

class CommonButton extends StatelessWidget {
  final void Function()? onTap;
  final String? text;


  CommonButton({this.onTap, this.text});

  @override
  Widget build(BuildContext context) {
    return MaterialButton(
      onPressed: onTap,
      color: appThemeColor,
      height: 55,
      minWidth: Get.width,
      child: TextWidget.poppinsMediumText(
          color: white,
          fontSize: 16,
          text: text
      ),
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10)
      ),
    );
  }
}

class MyBehavior extends ScrollBehavior {
  @override
  Widget buildOverscrollIndicator(
      BuildContext context, Widget child, ScrollableDetails details) {
    return child;
  }
}
