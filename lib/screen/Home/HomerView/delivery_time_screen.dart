import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lenskart/constants/colors.dart';
import 'package:lenskart/constants/images.dart';
import 'package:lenskart/widgets/commom_widgets.dart';
import 'package:lenskart/widgets/common_appbar.dart';
import 'package:lenskart/widgets/common_button.dart';
import 'package:lenskart/widgets/common_text_widget.dart';

class DeliveryScreen extends StatelessWidget {
  const DeliveryScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: white,
      body: Column(
        children: [
          ///AppBar view
          CommonAppBar.commonAppBar(text: "Delivery Time"),
          Expanded(
            child: ScrollConfiguration(
              behavior: MyBehavior(),
              child: SingleChildScrollView(
                  child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25.0),
                child: Column(
                  children: [
                    ///text view
                    textView(),

                    ///list view
                    listView(),

                    ///bottom view
                    bottomWidget()
                  ],
                ),
              )),
            ),
          )
        ],
      ),
    );
  }

  Widget textView() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: 25,
        ),
        Center(
          child: TextWidget.poppinsSemiBoldText(
              text: "We are here to serve!",
              color: appThemeColor,
              fontSize: 20),
        ),
        SizedBox(
          height: 20,
        ),
        RichText(
          text: TextSpan(
            text: "At ",
            style: TextStyle(
                color: black4A48, fontSize: 14, fontFamily: poppinsRegularFont),
            children: [
              TextSpan(
                text: "eyeshades.com",
                style: TextStyle(
                  color: appThemeColor,
                  fontSize: 14,
                  decoration: TextDecoration.underline,
                  fontFamily: poppinsRegularFont,
                ),
              ),
              TextSpan(
                text:
                    " we stay committed to our mission of enthusiastic customer satisfaction and delivering vision to india and the world.",
                style: TextStyle(
                  color: black4A48,
                  fontSize: 14,
                  fontFamily: poppinsRegularFont,
                ),
              ),
            ],
          ),
        ),
        SizedBox(
          height: 15,
        ),
        TextWidget.poppinsMediumText(
            fontSize: 16, color: black4A48, text: "You can order:"),
        SizedBox(
          height: 10,
        ),
        TextWidget.poppinsRegularText(
            text:
                "1 ) Online (Frame Size, 3D Try On, Home Eye Test, Return, Exchange - all available)",
            color: black4A48,
            fontSize: 14),
        SizedBox(
          height: 5,
        ),
        commonRichText(text: "2 ) At Srore", text2: "Search Nearby Store"),
        SizedBox(
          height: 5,
        ),
        commonRichText(
            text: "3 ) Chat with Expert", text2: "WhatsApp at 892-985-3854"),
        SizedBox(
          height: 5,
        ),
        commonRichText(
            text: "4 ) Chat with Expert", text2: "Call at 1800-111-111"),
        SizedBox(
          height: 5,
        ),
        commonRichText(
            text: "5 ) At Home Through our Home Service",
            text2: "Book Try At Home"),
        SizedBox(
          height: 15,
        ),
        TextWidget.poppinsRegularText(
            text:
                "We are committed to delivering Fully Sanitised Robotically Manufactured eyewear to your doorstep.",
            color: black4A48,
            fontSize: 14),
        SizedBox(
          height: 15,
        ),
        TextWidget.poppinsMediumText(
            text: "Our average delivery time is:",
            fontSize: 14,
            color: appThemeColor),
        SizedBox(
          height: 15,
        ),
        TextWidget.poppinsRegularText(
            text: "  \u2022 3 days in Metro Cities",
            color: black4A48,
            fontSize: 16),
        SizedBox(
          height: 10,
        ),
        TextWidget.poppinsRegularText(
            text: "  \u2022 5 days in non-Metro Cities",
            color: black4A48,
            fontSize: 16),
        SizedBox(
          height: 20,
        ),
        TextWidget.poppinsRegularText(
            text: "Pin code wise delivery time is available on product pages.",
            color: black4A48,
            fontSize: 14),
        SizedBox(
          height: 10,
        ),
        TextWidget.poppinsRegularText(
            text: "We thank you for your patience and faith in",
            color: black4A48,
            fontSize: 14),
        SizedBox(
          height: 10,
        ),
        RichText(
          text: TextSpan(
            children: [
              TextSpan(
                text: "eyeshades.com",
                style: TextStyle(
                  color: appThemeColor,
                  fontSize: 14,
                  decoration: TextDecoration.underline,
                  fontFamily: poppinsRegularFont,
                ),
              ),
              TextSpan(
                text: " Please stay safe and we are here to help!",
                style: TextStyle(
                  color: black4A48,
                  fontSize: 14,
                  fontFamily: poppinsRegularFont,
                ),
              ),
            ],
          ),
        ),
        SizedBox(
          height: 20,
        ),
        Center(
          child: TextWidget.poppinsRegularText(
              text: "Feel free to reach out to us at 1800-111-111 or",
              color: black4A48,
              fontSize: 14),
        ),
        SizedBox(
          height: 25,
        ),
        CommonButton(
          onTap: () {},
          text: "Buy Eyeglasses Now",
        ),
        SizedBox(
          height: 25,
        ),
        Divider(
          color: greyE0E0,
          thickness: 1,
        )
      ],
    );
  }

  Widget listView() {
    return Column(
      children: [
        SizedBox(
          height: 25,
        ),
        TextWidget.poppinsSemiBoldText(
            color: black4A48,
            fontSize: 16,
            text: "Safety Protocols at eyeshades Stores"),
        SizedBox(
          height: 20,
        ),
        Image.asset(
          Images.deliveryTimeStoreImage1,
          height: 184,
          width: Get.width,
        ),
        SizedBox(
          height: 25,
        ),
        TextWidget.poppinsSemiBoldText(
            color: black4A48,
            fontSize: 16,
            text:
                "Our products are manufactured using Automated Robotic Technology",
            textAlign: TextAlign.center),
        SizedBox(
          height: 20,
        ),
        Image.asset(
          Images.deliveryTimeStoreImage2,
          height: 184,
          width: Get.width,
        ),
        SizedBox(
          height: 25,
        ),
        Center(
          child: TextWidget.poppinsSemiBoldText(
              color: black4A48, fontSize: 16, text: "Looking for Eyeglasses?"),
        ),
        SizedBox(
          height: 20,
        ),
        Row(
          children: [
            Expanded(
                child: Image.asset(
              Images.lookingForEyesImage1,
              height: 150,
            )),
            SizedBox(
              width: 25,
            ),
            Expanded(
                child: Image.asset(
              Images.lookingForEyesImage2,
              height: 150,
            )),
          ],
        ),
        SizedBox(
          height: 25,
        ),
        TextWidget.poppinsSemiBoldText(
            color: black4A48,
            fontSize: 16,
            text: "Need Assistance in Buying? Talk To our Eyewear Expert",
            textAlign: TextAlign.center),
        SizedBox(
          height: 25,
        ),
        MaterialButton(
          onPressed: () {},
          child: TextWidget.poppinsMediumText(
            text: "Buy on Call",
            fontSize: 16,
            color: white
          ),
          height: 50,
          minWidth: 144,
          color: appThemeColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10)
          ),
        ),
        SizedBox(
          height: 30,
        ),
      ],
    );
  }

  Widget bottomWidget(){
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextWidget.poppinsSemiBoldText(
            color: black4A48,
            fontSize: 16,
            text: "Shop Conveniently at Store or App"
        ),
        SizedBox(
          height: 15,
        ),
        TextWidget.poppinsRegularText(
            text: "At Present, most of our stores are operational and you can easily shop for eyewear online on our App or website.",
            color: black4A48,
            fontSize: 14
        ),
        SizedBox(
          height: 20,
        ),
        TextWidget.poppinsSemiBoldText(
            color: black4A48,
            fontSize: 16,
            text: "Safety, Hygiene and Automation at Lenskart"
        ),
        SizedBox(
          height: 15,
        ),
        TextWidget.poppinsRegularText(
            text: "At Present, most of our stores are operational and you can easily shop for eyewear online on our App or website.",
            color: black4A48,
            fontSize: 14
        ),
        SizedBox(
          height: 30,
        ),
        TextWidget.poppinsSemiBoldText(
          text: "Stay Safe, Wear Safe!",
          fontSize: 28,
          color: black4A48
        ),
        SizedBox(
          height: 40,
        ),
      ],
    );
  }
}
