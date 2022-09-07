import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lenskart/constants/colors.dart';
import 'package:lenskart/constants/images.dart';
import 'package:lenskart/controller/cart_controller.dart';
import 'package:lenskart/screen/Home/home_screen.dart';
import 'package:lenskart/widgets/commom_widgets.dart';
import 'package:lenskart/widgets/common_appbar.dart';
import 'package:lenskart/widgets/common_button.dart';
import 'package:lenskart/widgets/common_text_widget.dart';

class TrackOrderScreen extends StatelessWidget {
  final TrackOrderController trackOrderController = Get.put(TrackOrderController());
  final TableColumnWidth defaultColumnWidth = const FlexColumnWidth(1.5);
  final List<Map> stepperLIst = [
    {"title":"Order Created","subTitle":"03 Aug"},
    {"title":"Preparing for Dispatch","subTitle":""},
    {"title":"On the Way","subTitle":"08 Aug"},
    {"title":"Delivered","subTitle":"10 Aug"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: white,
      body: Column(
        children: [
          ///AppBar view
          CommonAppBar.commonAppBar(text: "Track Your Order"),
          Expanded(
            child: ScrollConfiguration(
              behavior: MyBehavior(),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    SizedBox(
                      height: 15,
                    ),

                    ///order place view
                    thanksForPlacingView(),

                    ///order view
                    orderView(),

                    ///product view
                    productView(),

                    ///eye power view
                    SizedBox(
                      height: 15,
                    ),

                    ///eye power view
                    eyePowerView(),
                    SizedBox(
                      height: 25,
                    ),
                    trackingDetailView()
                  ],
                ),
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget thanksForPlacingView() {
    return Container(
      width: Get.width,
      decoration: BoxDecoration(color: white, boxShadow: [
        BoxShadow(color: black1010.withOpacity(0.08), blurRadius: 16)
      ]),
      padding: EdgeInsets.symmetric(vertical: 20),
      child: Column(
        children: [
          Image.asset(
            Images.paymentIcon,
            height: 80,
            width: 80,
          ),
          SizedBox(
            height: 10,
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 50),
            child: TextWidget.poppinsMediumText(
                color: black4A48,
                text: "Thanks for placing your order with us",
                fontSize: 20,
                textAlign: TextAlign.center),
          )
        ],
      ),
    );
  }

  Widget orderView() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 25.0, horizontal: 25.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              RichText(
                text: TextSpan(
                    text: "Order ID: ",
                    children: [
                      TextSpan(
                          text: "4148466455",
                          style: TextStyle(
                              fontFamily: poppinsMediumFont,
                              color: black4A48,
                              fontSize: 13))
                    ],
                    style: TextStyle(
                        fontSize: 13,
                        color: greyA2A7,
                        fontFamily: poppinsMediumFont)),
              ),
              RichText(
                text: TextSpan(
                    text: "Order Date: ",
                    children: [
                      TextSpan(
                          text: "03 Aug",
                          style: TextStyle(
                              fontFamily: poppinsMediumFont,
                              color: black4A48,
                              fontSize: 13))
                    ],
                    style: TextStyle(
                        fontSize: 13,
                        color: greyA2A7,
                        fontFamily: poppinsMediumFont)),
              )
            ],
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 10.0),
            child: Divider(
              color: greyE0E0,
              thickness: 1,
            ),
          ),
          RichText(
            text: TextSpan(
                text: "Total Price: ",
                children: [
                  TextSpan(
                      text: " ₹ 3000",
                      style: TextStyle(
                          fontFamily: poppinsMediumFont,
                          color: black4A48,
                          fontSize: 13))
                ],
                style: TextStyle(
                    fontSize: 13,
                    color: greyA2A7,
                    fontFamily: poppinsMediumFont)),
          ),
          SizedBox(
            height: 25,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              TextWidget.poppinsRegularText(
                  fontSize: 13,
                  color: black4A48,
                  text: "Get important updates on whatsApp"),
              Obx(
                () => Transform.scale(
                  scale: 0.6,
                  alignment: Alignment.centerRight,
                  child: CupertinoSwitch(
                    value: trackOrderController.isSwitch.value,
                    activeColor: appThemeColor,
                    onChanged: (val) {
                      trackOrderController.isSwitch.value = val;
                    },
                  ),
                ),
              ),
            ],
          )
        ],
      ),
    );
  }

  Widget productView() {
    return Container(
      decoration: BoxDecoration(color: white, boxShadow: [
        BoxShadow(color: black1010.withOpacity(0.08), blurRadius: 16)
      ]),
      padding: EdgeInsets.only(left: 30, right: 30, top: 20, bottom: 30),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextWidget.poppinsMediumText(
              text: "Arriving Fri, 19 Nov Order Created",
              color: appThemeColor,
              fontSize: 16),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 10.0),
            child: Divider(
              color: greyE0E0,
              thickness: 1,
            ),
          ),
          Row(
            children: [
              Image.asset(
                Images.recommendedListImage5,
                height: 39,
                width: 120,
              ),
              Spacer(),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextWidget.poppinsSemiBoldText(
                      color: black4A48, text: "Eyeshades Blu", fontSize: 16),
                  SizedBox(
                    height: 5,
                  ),
                  Row(
                    children: [
                      TextWidget.poppinsSemiBoldText(
                          text: "₹ 3000 ", fontSize: 16, color: black4A48),
                      TextWidget.poppinsSemiBoldText(
                          color: white9F9F, fontSize: 12, text: "₹ 3665 "),
                      TextWidget.poppinsSemiBoldText(
                          text: "70%off", fontSize: 16, color: appThemeColor)
                    ],
                  )
                ],
              )
            ],
          ),
        ],
      ),
    );
  }

  Widget eyePowerView() {
    return Container(
      decoration: BoxDecoration(color: white, boxShadow: [
        BoxShadow(color: black1010.withOpacity(0.08), blurRadius: 16)
      ]),
      padding: EdgeInsets.symmetric(horizontal: 25, vertical: 24),
      child: Obx(
        () => Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TextWidget.poppinsSemiBoldText(
                    color: black4A48, fontSize: 18, text: "Eye Power"),
                InkWell(
                  onTap: () {
                    trackOrderController.isOpen.value =
                        !trackOrderController.isOpen.value;
                  },
                  child: Icon(
                    trackOrderController.isOpen.value
                        ? Icons.keyboard_arrow_up
                        : Icons.keyboard_arrow_down,
                    color: appThemeColor,
                    size: 30,
                  ),
                )
              ],
            ),
            trackOrderController.isOpen.value
                ? Padding(
                  padding: const EdgeInsets.only(top: 10.0),
                  child: Column(
                      children: [
                        commonTrackOrderView(
                            text: "", text2: "Right", text3: "Left"),
                        commonTrackOrderView(
                            text: "Spherical (SPH)",
                            text2: "-1.00",
                            text3: "0.00"),
                        commonTrackOrderView(
                            text: "Cylindrical (CYL)",
                            text2: "-0.50",
                            text3: "-2.00"),
                        commonTrackOrderView(
                            text: "Cylindrical (CYL)",
                            text2: "-0.50",
                            text3: "-2.00"),
                        commonTrackOrderView(
                            text: "Axis (0-180)", text2: "17", text3: "167"),
                        commonTrackOrderView(
                            text: "Pupil Distance (PD)", text2: "30", text3: "30")
                      ],
                    ),
                )
                : Container()
          ],
        ),
      ),
    );
  }

  Widget trackingDetailView(){
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 25.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextWidget.poppinsSemiBoldText(
            fontSize: 16,
            color: black4A48,
            text: "Tracking Details"
          ),
          SizedBox(
            height: 10,
          ),
          Container(
              color: Colors.white,
              child: ListView.builder(
                  itemCount: stepperLIst.length,
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemBuilder: (context, position) {
                    return IntrinsicHeight(
                      child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Column(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.start,
                              // verticalDirection: VerticalDirection.down,
                              children: [
                                Container(
                                  height: 14,
                                  width: 14,
                                  decoration: BoxDecoration(
                                    color: appThemeColor,
                                    shape: BoxShape.circle,
                                    // border: Border.all(color:position<=1?blue:whiteE8,width: 1)
                                  ),
                                ),
                                position<stepperLIst.length-1?Expanded(
                                  child: Container(
                                    width: 2,
                                    color: appThemeColor,
                                  ),
                                ):Container()
                                // CustomPaint(painter: LineDashedPainter(lineColor: Colors.grey))

                              ],
                            ),
                            SizedBox(width: 10),
                            Expanded(
                              child:  Column(
                                  mainAxisSize: MainAxisSize.min,
                                  crossAxisAlignment: CrossAxisAlignment.stretch,
                                  children: [
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        TextWidget.poppinsMediumText(
                                            text: stepperLIst[position]["title"],
                                            color: black4A48,
                                            fontSize: 14
                                        ),
                                        position==1?Obx(
                                          ()=> InkWell(
                                            onTap: (){
                                              trackOrderController.stepper.value = !trackOrderController.stepper.value;
                                            },
                                            child: Icon(trackOrderController.stepper.value?Icons.keyboard_arrow_up:Icons.keyboard_arrow_down,
                                              color: appThemeColor,
                                              size: 30,
                                            ),
                                          ),
                                        ):TextWidget.poppinsRegularText(
                                            text: stepperLIst[position]["subTitle"],
                                            color: black4A48,
                                            fontSize: 14
                                        )
                                      ],
                                    ),
                                    position==1?Obx(() => trackOrderController.stepper.value?Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        TextWidget.poppinsRegularText(
                                            color: black4A48,
                                            fontSize: 14,
                                            text: "Check out how your product is prepared"
                                        ),
                                        SizedBox(
                                          height: 25,
                                        ),
                                        Image.asset(Images.trackDetailImage,height: 184,width: Get.width,)

                                      ],
                                    ):Container()):Container(),
                                    position==3?Container():Padding(
                                      padding: EdgeInsets.only(top: 20,bottom: 20),
                                      child: Divider(
                                        color: greyE0E0,
                                        thickness: 1,
                                      ),
                                    )

                                  ],
                                ),
                              ),
                          ]),
                    );
                  })),
          SizedBox(
            height: 40,
          ),
          CommonButton(
            onTap: (){
              Get.to(HomeScreen());
            },
            text: "Back To Home",
          ),
          SizedBox(
            height: 60,
          ),
        ],
      ),
    );
  }
}
