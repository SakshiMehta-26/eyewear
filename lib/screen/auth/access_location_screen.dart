import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:lenskart/constants/colors.dart';
import 'package:lenskart/constants/images.dart';
import 'package:lenskart/screen/auth/enter_otp_screen.dart';
import 'package:lenskart/widgets/common_button.dart';
import 'package:lenskart/widgets/common_text_widget.dart';

class AccessLocationScreen extends StatelessWidget {
  const AccessLocationScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: white,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 25),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 60,
            ),
            topWidget(),
            SizedBox(
              height: 40,
            ),
            centerWidget(),
            Spacer(),
            bottomWidget(),
            SizedBox(
              height: 65,
            )
          ],
        ),
      ),
    );
  }

  Widget topWidget() {
    return Center(
        child: SvgPicture.asset(
      Images.lensKartLogo,
      height: 80,
      width: 127,
    ));
  }

  Widget centerWidget() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextWidget.poppinsSemiBoldText(
            text: "We will access your location!",
            color: black4A48,
            fontSize: 22),
        SizedBox(
          height: 10,
        ),
        TextWidget.poppinsRegularText(
            text: "\u2022 See neardy stores & services",fontSize: 14,color: black4A48),
        SizedBox(
          height: 10,
        ),
        TextWidget.poppinsRegularText(text: "\u2022 Get faster delivery",fontSize: 14,color: black4A48)
      ],
    );
  }

  Widget bottomWidget() {
    return Column(
      children: [
        Center(
          child: Text(
            "SKIP",
            style: TextStyle(
              fontSize: 16,
              color: black4A48,
              fontFamily: poppinsSemiBoldFont,
              decoration: TextDecoration.underline,
            ),
          ),
        ),
        SizedBox(
          height: 30,
        ),
        CommonButton(
          text: "Allow",
          onTap: (){
            Get.to(EnterOtpScreen());
          },
        )
      ],
    );
  }
}
