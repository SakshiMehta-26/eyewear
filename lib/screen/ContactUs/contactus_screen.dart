import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:lenskart/constants/colors.dart';
import 'package:lenskart/constants/images.dart';
import 'package:lenskart/screen/ContactUs/contactus_screen2.dart';
import 'package:lenskart/widgets/common_appbar.dart';
import 'package:lenskart/widgets/common_text_widget.dart';

class ContactUsScreen extends StatelessWidget {
  const ContactUsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: white,
      body: Column(
        children: [
          ///AppBar view
          CommonAppBar.commonAppBar(text: "Contact Us"),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25.0),
              child: InkWell(
                onTap: (){
                  Get.to(ContactUs2Screen());
                },
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SvgPicture.asset(Images.contactUsImage),
                    SizedBox(
                      height: 20,
                    ),
                    TextWidget.poppinsSemiBoldText(
                      text: "Connecting you to Customer Support...",
                      color: black4A48,
                      fontSize: 18,
                      textAlign: TextAlign.center
                    ),
                    SizedBox(
                      height: 15,
                    ),
                    TextWidget.poppinsRegularText(
                      fontSize: 13.8,
                      color: black4A48,
                      text: "The support Widget will load in a moment. in case it doesn’t, keep on refreshing the page."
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
}
