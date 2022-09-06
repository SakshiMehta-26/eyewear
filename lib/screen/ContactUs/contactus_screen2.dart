import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:lenskart/constants/colors.dart';
import 'package:lenskart/constants/images.dart';
import 'package:lenskart/screen/ContactUs/conversation_screen.dart';
import 'package:lenskart/widgets/common_appbar.dart';
import 'package:lenskart/widgets/common_button.dart';
import 'package:lenskart/widgets/common_text_widget.dart';

class ContactUs2Screen extends StatelessWidget {
  const ContactUs2Screen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: white,
      body: Column(
        children: [
          ///AppBar view
          CommonAppBar.commonAppBar(text: "Contact Us"),
          Expanded(
            child: ScrollConfiguration(
              behavior: MyBehavior(),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    ///Welcome to eyeshade view
                    welcomeToEyeShadeView(),

                    ///center container view
                    centerContainerView(),

                    ///Bottom view
                    SizedBox(
                      height: 65,
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 25.0),
                      child: CommonButton(
                        onTap: () {
                          Get.to(ConversationScreen());
                        },
                        text: "New Conversation",
                      ),
                    ),
                    SizedBox(
                      height: 65,
                    ),
                  ],
                ),
              ),
            ),
          )
        ],
      ),
    );
  }

  welcomeToEyeShadeView() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 25.0, vertical: 25),
      child: Stack(
        alignment: Alignment.centerRight,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Align(
                alignment: Alignment.topLeft,
                child: SvgPicture.asset(
                  Images.lensKartLogo,
                  height: 50,
                  width: 80,
                ),
              ),
              SizedBox(
                height: 10,
              ),
              TextWidget.poppinsSemiBoldText(
                  text: "Welcome to Eyeshades", color: black4A48, fontSize: 18),
              TextWidget.poppinsRegularText(
                  text: "How can we help you?", color: black4A48, fontSize: 14)
            ],
          ),
          SvgPicture.asset(Images.speakerHigh)
        ],
      ),
    );
  }

  Widget centerContainerView() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 17.0),
      child: Container(
        decoration: BoxDecoration(
            color: white,
            borderRadius: BorderRadius.circular(8),
            boxShadow: [
              BoxShadow(color: black.withOpacity(0.10), blurRadius: 16)
            ]),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 42.0),
          child: Column(
            children: [
              SizedBox(
                height: 25,
              ),
              TextWidget.poppinsSemiBoldText(
                  color: black4A48,
                  fontSize: 20,
                  text: "Start a conversation with our team of experts now!"),
              SizedBox(
                height: 30,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SvgPicture.asset(Images.contactUsPersonImage1),
                  SvgPicture.asset(Images.contactUsPersonImage2),
                ],
              ),
              SizedBox(
                height: 140,
              )
            ],
          ),
        ),
      ),
    );
  }
}
