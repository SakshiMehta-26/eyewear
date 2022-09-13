import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:lenskart/constants/colors.dart';
import 'package:lenskart/constants/images.dart';
import 'package:lenskart/screen/ContactUs/contactus_screen.dart';
import 'package:lenskart/screen/EyeGlasses/contactlens_screen.dart';
import 'package:lenskart/screen/EyeGlasses/eyeglasses_screen.dart';
import 'package:lenskart/screen/FAQ/faq_screen.dart';
import 'package:lenskart/screen/MemberShip/eyeshade_membership_screen.dart';
import 'package:lenskart/screen/Notification/notification_screen.dart';
import 'package:lenskart/screen/order/myorder_screen.dart';
import 'package:lenskart/widgets/common_button.dart';
import 'package:lenskart/widgets/common_text_widget.dart';

commonProductDetailWidget(icon, text, subText) => Row(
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
                    fontSize: 12, text: text, color: black4A48),
                TextWidget.poppinsMediumText(
                    fontSize: 12,
                    text: "3 business days",
                    color: appThemeColor),
              ],
            ),
            SizedBox(
              height: 5,
            ),
            TextWidget.poppinsMediumText(
                color: greyA2A7, text: subText, fontSize: 12)
          ],
        )
      ],
    );

productDetailCommonColumn(text) => Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextWidget.poppinsSemiBoldText(
              text: text, color: black4A48, fontSize: 16),
          SizedBox(
            height: 10,
          ),
          TextWidget.poppinsRegularText(
              text:
                  "Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchanged.",
              fontSize: 14,
              color: black4A48)
        ],
      ),
    );

commonTrackOrderView({text, text2, text3}) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 5.0),
    child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
      Expanded(
        flex: 2,
        child: TextWidget.poppinsMediumText(
            text: text, fontSize: 14, color: black4A48),
      ),
      Expanded(
        child: TextWidget.poppinsMediumText(
            text: text2, fontSize: 14, color: black4A48),
      ),
      Flexible(
        flex: 0,
        child: TextWidget.poppinsMediumText(
            text: text3, fontSize: 14, color: black4A48),
      )
    ]),
  );
}

commonSpecificationRow(text, text2) {
  return TableRow(children: [
    Container(
      child: TextWidget.poppinsRegularText(
          color: greyA2A7, fontSize: 14, text: text),
      padding: EdgeInsets.only(bottom: 10),
    ),
    Container(
      child: TextWidget.poppinsRegularText(
          color: black4A48, fontSize: 14, text: text2),
      padding: EdgeInsets.only(bottom: 10),
    )
  ]);
}

lensTypeDialogCommonText(text) =>
    TextWidget.poppinsLightText(text: text, color: black4A48, fontSize: 16);

cartCommonRow(text, text2) => Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        TextWidget.poppinsRegularText(
            text: text, color: black4A48, fontSize: 14),
        TextWidget.poppinsRegularText(
            text: text2, color: black4A48, fontSize: 14),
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
        padding:
            const EdgeInsets.only(left: 25.0, right: 25, top: 15, bottom: 30),
        child: Row(
          children: [
            MaterialButton(
              onPressed: () {},
              height: 50,
              minWidth: 120,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                  side: BorderSide(color: appThemeColor, width: 1)),
              child: Row(
                children: [
                  SvgPicture.asset(Images.whatsappLogo),
                  TextWidget.poppinsMediumText(
                      fontSize: 16, color: appThemeColor, text: "Help")
                ],
              ),
            ),
            SizedBox(
              width: 15,
            ),
            Expanded(
                child: CommonButton(
              text: text,
              onTap: onTap,
            ))
          ],
        )),
  );
}

commonContactLentRow({text, text2}) => Row(
      children: [
        Expanded(
          child: Container(
            height: 50,
            alignment: Alignment.center,
            decoration: BoxDecoration(
                border: Border.all(color: black4A48, width: 1),
                borderRadius: BorderRadius.circular(5)),
            child: TextWidget.poppinsMediumText(
                text: text, color: black4A48, fontSize: 14),
          ),
        ),
        SizedBox(
          width: 15,
        ),
        Container(
          height: 50,
          width: 110,
          alignment: Alignment.center,
          decoration: BoxDecoration(
              border: Border.all(color: black4A48, width: 1),
              borderRadius: BorderRadius.circular(5)),
          child: TextWidget.poppinsMediumText(
              text: text2, color: black4A48, fontSize: 14),
        ),
      ],
    );

commonContactLentRow2({text, text2}) => Row(
      children: [
        Container(
          height: 50,
          width: 110,
          alignment: Alignment.center,
          decoration: BoxDecoration(
              border: Border.all(color: black4A48, width: 1),
              borderRadius: BorderRadius.circular(5)),
          child: TextWidget.poppinsMediumText(
              text: text, color: black4A48, fontSize: 14),
        ),
        SizedBox(
          width: 15,
        ),
        Expanded(
          child: Container(
            height: 50,
            alignment: Alignment.center,
            decoration: BoxDecoration(
                border: Border.all(color: black4A48, width: 1),
                borderRadius: BorderRadius.circular(5)),
            child: TextWidget.poppinsMediumText(
                text: text2, color: black4A48, fontSize: 14),
          ),
        ),
      ],
    );

commonPowerContainer({text, subText}) => Expanded(
      child: Container(
        height: 60,
        alignment: Alignment.center,
        decoration: BoxDecoration(
            border: Border.all(color: black4A48, width: 1),
            borderRadius: BorderRadius.circular(5)),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextWidget.poppinsMediumText(
                fontSize: 14, color: black4A48, text: text),
            SizedBox(
              height: 5,
            ),
            TextWidget.poppinsRegularText(
                fontSize: 10, color: black4A48, text: subText),
          ],
        ),
      ),
    );

commonLensSolutionContainer({image, text}) => Container(
      height: 100,
      width: Get.width,
      decoration: BoxDecoration(
          border: Border.all(color: black4A48, width: 1),
          borderRadius: BorderRadius.circular(5)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            image,
            height: 80,
            width: 50,
          ),
          SizedBox(
            width: 25,
          ),
          TextWidget.poppinsMediumText(
              color: black4A48, text: text, fontSize: 14)
        ],
      ),
    );

commonRichText({text, text2}) => RichText(
        text: TextSpan(
            text: text,
            style: TextStyle(
                color: black4A48, fontSize: 14, fontFamily: poppinsRegularFont),
            children: [
          TextSpan(
            text: "(",
            style: TextStyle(
              color: black4A48,
              fontSize: 14,
              fontFamily: poppinsRegularFont,
            ),
          ),
          TextSpan(
            text: text2,
            style: TextStyle(
              color: appThemeColor,
              fontSize: 14,
              fontFamily: poppinsRegularFont,
            ),
          ),
          TextSpan(
            text: ")",
            style: TextStyle(
              color: black4A48,
              fontSize: 14,
              fontFamily: poppinsRegularFont,
            ),
          ),
        ]));

final List<Map> bottomSheetList = [
  {
    "image": Images.eyeglassBottomSheetImage1,
    "title": "Vincent Chase\nEyeshades Air".toUpperCase(),
    "price": "₹ 1199",
    "subText": "With Lenses",
    "offer": "Buy 1 Get 1"
  },
  {
    "image": Images.eyeglassBottomSheetImage2,
    "title": "JOHN JACOBS\nNEW BALANCE",
    "price": "₹ 2500",
    "subText": "With Lenses",
    "offer": "Buy 1 Get 1"
  },
  {
    "image": Images.eyeglassBottomSheetImage3,
    "title": "SALE EXCLUSIVE",
    "price": "₹ 999",
    "subText": "Onwards",
    "offer": "Up To 70% Off"
  },
];

final List<Map> bottomSheetList2 = [
  {
    "image": Images.contactLensImage1,
    "title": "Aqualens, Bausch\n& Lomb >",
    "subText": "Clear Lenses"
  },
  {
    "image": Images.contactLensImage2,
    "title": "Aqualens,\nFreshlook >",
    "subText": "Color Lenses"
  },
  {
    "image": Images.contactLensImage1,
    "title": "Lens Solution >",
    "subText": "From ₹ 123"
  },
];

final List<Map> drawerList = [
  {
    "image": Images.myOrder,
    "title": "My Orders",
    "onTap": () {
      Get.to(MyOrderScreen());
    }
  },
  {"image": Images.bell, "title": "Notifications", "onTap": () {
    Get.to(NotificationScreen());
  }},
  {"image": Images.crown, "title": "Eyeshades Membership", "onTap": () {
    Get.to(EyeShadeMemberShipScreen());
  }},
  {"image": Images.star, "title": "Rate Us", "onTap": () {}},
  {"image": Images.faq, "title": "FAQ", "onTap": () {
    Get.to(FaqScreen());
  }},
  {"image": Images.contactUs, "title": "Contact Us", "onTap": () {
    Get.to(ContactUsScreen());
  }},
];


Widget commonAboutUsScreenColumn({text, text2}){
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      TextWidget.poppinsMediumText(
        color: black4A48,
        text: text,
        fontSize: 16
      ),
      TextWidget.poppinsRegularText(
          color: greyA2A7,
          text: text2,
          fontSize: 14
      ),
    ],
  );
}

Widget commonSavePowerRow({text, number}){
  return  Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      TextWidget.poppinsMediumText(
          color: black4A48,
          text: text,
          fontSize: 12
      ),
      Container(
        height: 35,
        width: 80,
        decoration: BoxDecoration(
            color: white,
            borderRadius: BorderRadius.circular(8),
            boxShadow: [
              BoxShadow(
                  color: black.withOpacity(0.10),
                  blurRadius: 16
              )
            ]
        ),
        padding: EdgeInsets.symmetric(horizontal: 10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            TextWidget.poppinsMediumText(
                color: greyA2A7,
                fontSize: 12,
                text: number
            ),
            Icon(Icons.keyboard_arrow_down_outlined,color: black4A48,)
          ],
        ),
      ),
      Container(
        height: 35,
        width: 80,
        decoration: BoxDecoration(
            color: white,
            borderRadius: BorderRadius.circular(8),
            boxShadow: [
              BoxShadow(
                  color: black.withOpacity(0.10),
                  blurRadius: 16
              )
            ]
        ),
        padding: EdgeInsets.symmetric(horizontal: 10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            TextWidget.poppinsMediumText(
                color: greyA2A7,
                fontSize: 12,
                text: "-2.25"
            ),
            Icon(Icons.keyboard_arrow_down_outlined,color: black4A48,)
          ],
        ),
      ),
      Container(
        height: 35,
        width: 80,
        padding: EdgeInsets.only(left: 10),
        alignment: Alignment.centerLeft,
        child: TextWidget.poppinsMediumText(
            text: "10",
            fontSize: 12,
            color: greyA2A7
        ),
        decoration: BoxDecoration(
            color: white,
            borderRadius: BorderRadius.circular(8),
            boxShadow: [
              BoxShadow(
                  color: black.withOpacity(0.10),
                  blurRadius: 16
              )
            ]
        ),
      )
    ],
  );
}

Widget commonSavePowerRow2({text, number}){
  return  Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      TextWidget.poppinsMediumText(
          color: black4A48,
          text: text,
          fontSize: 12
      ),
      Container(
        height: 35,
        width: 80,
        decoration: BoxDecoration(
            color: white,
            borderRadius: BorderRadius.circular(8),
            boxShadow: [
              BoxShadow(
                  color: black.withOpacity(0.10),
                  blurRadius: 16
              )
            ]
        ),
        padding: EdgeInsets.symmetric(horizontal: 10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            TextWidget.poppinsMediumText(
                color: greyA2A7,
                fontSize: 12,
                text: number
            ),
            Icon(Icons.keyboard_arrow_down_outlined,color: black4A48,)
          ],
        ),
      ),
      Container(
        height: 35,
        width: 80,
        decoration: BoxDecoration(
            color: white,
            borderRadius: BorderRadius.circular(8),
            boxShadow: [
              BoxShadow(
                  color: black.withOpacity(0.10),
                  blurRadius: 16
              )
            ]
        ),
        padding: EdgeInsets.symmetric(horizontal: 10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            TextWidget.poppinsMediumText(
                color: greyA2A7,
                fontSize: 12,
                text: "-2.25"
            ),
            Icon(Icons.keyboard_arrow_down_outlined,color: black4A48,)
          ],
        ),
      ),
      Container()
    ],
  );
}

Widget commonDrawer({onTap}) {
  return Drawer(
    backgroundColor: white,
    child: Column(
      children: [
        AppBar(
          leading: Padding(
            padding: const EdgeInsets.only(left: 10.0),
            child: InkWell(
                onTap: onTap, child: Icon(Icons.close, color: appThemeColor)),
          ),
          title: SvgPicture.asset(
            Images.eyeShades,
            width: 100,
            height: 16,
          ),
          backgroundColor: white,
          elevation: 0,
        ),
        SizedBox(
          height: 30,
        ),
        ListView.builder(
          itemCount: drawerList.length,
          shrinkWrap: true,
          padding: EdgeInsets.symmetric(horizontal: 25),
          itemBuilder: (context, index) => Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 15.0),
                child: InkWell(
                  onTap: drawerList[index]["onTap"],
                  child: Row(
                    children: [
                      SvgPicture.asset(drawerList[index]["image"]),
                      SizedBox(
                        width: 20,
                      ),
                      TextWidget.poppinsMediumText(
                          color: black4A48,
                          fontSize: 16,
                          text: drawerList[index]["title"])
                    ],
                  ),
                ),
              ),
              index == 5
                  ? Container()
                  : Divider(
                      color: greyC3C3,
                    )
            ],
          ),
        ),
      ],
    ),
  );
}

bottomSheet() {
  return Get.bottomSheet(
    Container(
      height: 500,
      child: Padding(
        padding: const EdgeInsets.only(top: 30.0),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 25.0),
              child: Row(
                children: [
                  InkWell(
                    onTap: () {
                      Get.back();
                    },
                    child: Icon(
                      Icons.close,
                      color: black4A48,
                      size: 30,
                    ),
                  ),
                  SizedBox(
                    width: 25,
                  ),
                  TextWidget.poppinsSemiBoldText(
                      text: "Eyeglasses", fontSize: 18, color: black4A48)
                ],
              ),
            ),
            SizedBox(
              height: 25,
            ),
            Expanded(
              child: ScrollConfiguration(
                behavior: MyBehavior(),
                child: ListView.builder(
                  padding: EdgeInsets.symmetric(horizontal: 12),
                  itemCount: bottomSheetList.length,
                  shrinkWrap: true,
                  itemBuilder: (context, index) => Padding(
                    padding: const EdgeInsets.only(bottom: 15.0),
                    child: Container(
                      width: Get.width,
                      height: 113,
                      decoration: BoxDecoration(
                          color: white,
                          borderRadius: BorderRadius.circular(10),
                          boxShadow: [
                            BoxShadow(
                                color: black1010.withOpacity(0.08),
                                blurRadius: 16)
                          ]),
                      child: InkWell(
                        onTap: () {
                          Get.to(EyeglassesScreen());
                        },
                        child: Row(
                          children: [
                            Image.asset(bottomSheetList[index]["image"]),
                            SizedBox(
                              width: 15,
                            ),
                            Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                TextWidget.poppinsRegularText(
                                    color: black4A48,
                                    text: bottomSheetList[index]["title"],
                                    fontSize: 10),
                                SizedBox(
                                  height: 15,
                                ),
                                Row(
                                  children: [
                                    TextWidget.poppinsSemiBoldText(
                                        fontSize: 16,
                                        text: bottomSheetList[index]["price"],
                                        color: appThemeColor),
                                    SizedBox(
                                      width: 5,
                                    ),
                                    TextWidget.poppinsRegularText(
                                        color: black4A48,
                                        text: bottomSheetList[index]["subText"],
                                        fontSize: 10)
                                  ],
                                ),
                                SizedBox(
                                  height: 9,
                                ),
                                TextWidget.poppinsRegularText(
                                    color: black4A48,
                                    text: bottomSheetList[index]["offer"],
                                    fontSize: 10)
                              ],
                            )
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    ),
    isScrollControlled: true,
    backgroundColor: white,
  );
}

orderDetailRichTextBox({text, text2}) => RichText(
      text: TextSpan(
        text: text,
        style: TextStyle(
          color: black4A48,
          fontSize: 14,
          fontFamily: poppinsMediumFont
        ),
        children: [
          TextSpan(
            text: text2,
            style: TextStyle(
                color: greyA2A7,
                fontSize: 14,
                fontFamily: poppinsRegularFont
            ),
          )
        ]
      ),
    );

bottomSheet2() {
  return Get.bottomSheet(
    Container(
      height: 500,
      child: Padding(
        padding: const EdgeInsets.only(top: 30.0),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 25.0),
              child: Row(
                children: [
                  InkWell(
                    onTap: () {
                      Get.back();
                    },
                    child: Icon(
                      Icons.close,
                      color: black4A48,
                      size: 30,
                    ),
                  ),
                  SizedBox(
                    width: 25,
                  ),
                  TextWidget.poppinsSemiBoldText(
                      text: "Contact Lenses", fontSize: 18, color: black4A48)
                ],
              ),
            ),
            SizedBox(
              height: 25,
            ),
            Expanded(
              child: ScrollConfiguration(
                behavior: MyBehavior(),
                child: ListView.builder(
                  padding: EdgeInsets.symmetric(horizontal: 12),
                  itemCount: bottomSheetList2.length,
                  shrinkWrap: true,
                  itemBuilder: (context, index) => Padding(
                    padding: const EdgeInsets.only(bottom: 15.0),
                    child: Container(
                      width: Get.width,
                      height: 113,
                      decoration: BoxDecoration(
                          color: white,
                          borderRadius: BorderRadius.circular(10),
                          boxShadow: [
                            BoxShadow(
                                color: black1010.withOpacity(0.08),
                                blurRadius: 16)
                          ]),
                      child: InkWell(
                        onTap: () {
                          Get.to(ContactLensScreen());
                        },
                        child: Row(
                          children: [
                            Image.asset(bottomSheetList2[index]["image"]),
                            SizedBox(
                              width: 15,
                            ),
                            Padding(
                              padding:
                                  const EdgeInsets.symmetric(vertical: 10.0),
                              child: Column(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  TextWidget.poppinsRegularText(
                                      color: black4A48,
                                      text: bottomSheetList2[index]["title"],
                                      fontSize: 10),
                                  TextWidget.poppinsSemiBoldText(
                                      color: appThemeColor,
                                      text: bottomSheetList2[index]["subText"],
                                      fontSize: 16)
                                ],
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    ),
    isScrollControlled: true,
    backgroundColor: white,
  );
}
