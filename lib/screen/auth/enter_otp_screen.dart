import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:lenskart/constants/colors.dart';
import 'package:lenskart/constants/images.dart';
import 'package:lenskart/screen/auth/timetopose_screen.dart';
import 'package:lenskart/widgets/common_button.dart';
import 'package:lenskart/widgets/common_text_widget.dart';
import 'package:pinput/pin_put/pin_put.dart';

class EnterOtpScreen extends StatelessWidget {


  final TextEditingController _pinPutController = TextEditingController();
  final FocusNode _pinPutFocusNode = FocusNode();

  BoxDecoration get _pinPutDecoration {
    return BoxDecoration(
      border: Border(
        bottom: BorderSide(color: appThemeColor, width: 2),
      ),
      color: white,
    );
  }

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

  Widget centerWidget(){
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextWidget.poppinsSemiBoldText(
            text: "Enter OTP!",
            color: black4A48,
            fontSize: 22),
        SizedBox(
          height: 10,
        ),
        TextWidget.poppinsRegularText(
            text: "Enter the verification code sent to your Mobile",color: black4A48,fontSize: 14,
        ),
        SizedBox(
          height: 40,
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 25),
          child: Container(
            color: white,
            child: PinPut(
              fieldsCount: 4,
              textStyle: TextStyle(
                fontFamily: poppinsSemiBoldFont,
                fontSize: 28,
                color: black4A48,
              ),
              cursorColor: black4A48,
              cursorHeight: 24.0,
              cursor: Container(
                height: 24,
                width: 2,
                color: black4A48,
              ),
              focusNode: _pinPutFocusNode,
              controller: _pinPutController,
              submittedFieldDecoration: _pinPutDecoration.copyWith(),
              selectedFieldDecoration: _pinPutDecoration.copyWith(),
              followingFieldDecoration: _pinPutDecoration.copyWith(),
              disabledDecoration: _pinPutDecoration.copyWith(),
            ),
          ),
        ),
      ],
    );
  }

  Widget bottomWidget(){
    return CommonButton(
      onTap: (){
        Get.to(TimeToPoseScreen());
      },
      text: "Continue",
    );
  }

}
