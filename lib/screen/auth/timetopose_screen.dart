import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:lenskart/constants/colors.dart';
import 'package:lenskart/constants/images.dart';
import 'package:lenskart/screen/Camera/tap_to_capture_screen.dart';
import 'package:lenskart/screen/Home/home_screen.dart';
import 'package:lenskart/widgets/common_button.dart';
import 'package:lenskart/widgets/common_text_widget.dart';

class TimeToPoseScreen extends StatelessWidget {
  const TimeToPoseScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    print(Get.height.toString());
    return Scaffold(
      backgroundColor: white,
      body: Stack(
        children: [
          Column(
            children: [
              SizedBox(
                height: 500,
                width: Get.width,
                child: Image.asset(
                  Images.timeToPosePersonImage,
                  fit: BoxFit.fill,
                ),
              ),
            ],
          ),
          Positioned(
            bottom: 0,
            child: Container(
              width: Get.width,
              decoration: BoxDecoration(
                color: white,
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(15),
                  topLeft: Radius.circular(15)
                )
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25,vertical: 30),
                child: Column(
                  children: [
                     TextWidget.poppinsSemiBoldText(
                       text: "Time to Pose",
                       color: black4A48,
                       fontSize: 22
                     ),
                    SizedBox(
                      height: 5,
                    ),
                    TextWidget.poppinsRegularText(
                      text: "Snap a selfie to Know your correct frame size",
                      color: black4A48,
                      fontSize: 14
                    ),
                    SizedBox(
                      height: 35,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SvgPicture.asset(Images.cube),
                        SizedBox(
                          width: 10,
                        ),
                        TextWidget.poppinsRegularText(
                          fontSize: 14,
                          color: black4A48,
                          text: "Crafted using AR Technology"
                        )
                      ],
                    ),
                    SizedBox(
                      height: 15,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SvgPicture.asset(Images.eyeglasses),
                        SizedBox(
                          width: 10,
                        ),
                        TextWidget.poppinsRegularText(
                            fontSize: 14,
                            color: black4A48,
                            text: "Frames curated instantly"
                        )
                      ],
                    ),
                    SizedBox(
                      height: 48,
                    ),
                    CommonButton(
                      text: "Let’s Get Started",
                      onTap: (){
                        Get.to(TapToCaptureScreen());
                      },
                    ),
                    SizedBox(
                      height: 10,
                    )
                  ],
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
