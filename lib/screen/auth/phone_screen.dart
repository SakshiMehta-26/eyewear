import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:lenskart/constants/colors.dart';
import 'package:lenskart/constants/images.dart';
import 'package:lenskart/controller/phone_controller.dart';
import 'package:lenskart/screen/auth/access_location_screen.dart';
import 'package:lenskart/widgets/common_button.dart';
import 'package:lenskart/widgets/common_text_widget.dart';

class PhoneScreen extends StatelessWidget {
  final TextEditingController phoneTextController = TextEditingController();
  final PhoneController phoneController = Get.put(PhoneController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: white,
        resizeToAvoidBottomInset: false,
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25),
          child: Column(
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
        ));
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
            fontSize: 22, color: black4A48, text: "Your Phone Number!"),
        SizedBox(
          height: 25,
        ),
        Container(
          decoration: BoxDecoration(
            color: white,
            boxShadow: [
              BoxShadow(
                  color: black4A48.withOpacity(0.10),
                  offset: Offset(0, 4),
                  blurRadius: 20),
            ],
          ),
          child: TextFormField(
            cursorColor: black4A48,
            style: TextStyle(
                fontFamily: poppinsRegularFont, color: black4A48, fontSize: 14),
            controller: phoneTextController,
            keyboardType: TextInputType.phone,
            decoration: InputDecoration(
              hintText: "Phone Number",
              hintStyle: TextStyle(
                  fontSize: 14,
                  color: greyACAC,
                  fontFamily: poppinsRegularFont),
              prefixIcon: Padding(
                padding: const EdgeInsets.only(left: 15, right: 15),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextWidget.poppinsMediumText(
                        color: black4A48, text: "+91", fontSize: 16),
                    SizedBox(
                      width: 8,
                    ),
                    SvgPicture.asset(Images.arrowDown),
                    SizedBox(
                      width: 10,
                    ),
                    Container(
                      height: 30,
                      width: 2,
                      color: greyEBEB,
                    )
                  ],
                ),
              ),
              enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(color: white, width: 1)),
              focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(color: white, width: 1)),
              border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(color: white, width: 1)),
            ),
          ),
        ),
        SizedBox(
          height: 20,
        ),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Obx(
              () => Transform.scale(
                scale: 0.7,
                child: CupertinoSwitch(
                  onChanged: (val) => phoneController.isSwitch.toggle(),
                  value: phoneController.isSwitch.value,
                  activeColor: appThemeColor,
                ),
              ),
            ),
            SizedBox(
              width: 10,
            ),
            Expanded(child: TextWidget.poppinsRegularText(
                fontSize: 14,
                color: black4A48,
                text: "Get important updates on whatsApp"))
          ],
        )
      ],
    );
  }

  Widget bottomWidget(){
    return Column(
      children: [
        TextWidget.poppinsRegularText(
            text: "By signing in you agree to our",
            color: black4A48,
            fontSize: 14),
        Text(
          "Terms of Service & Privacy Policy",
          style: TextStyle(
              fontSize: 14,
              color: appThemeColor,
              fontFamily: poppinsSemiBoldFont,
              decoration: TextDecoration.underline,
          ),
        ),
        SizedBox(
          height: 30,
        ),
        CommonButton(
          onTap: (){
            Get.to(AccessLocationScreen());
          },
          text: "Continue",
        )
      ],
    );
  }
}
