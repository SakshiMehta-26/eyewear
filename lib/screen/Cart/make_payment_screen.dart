import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:lenskart/constants/colors.dart';
import 'package:lenskart/constants/images.dart';
import 'package:lenskart/controller/cart_controller.dart';
import 'package:lenskart/screen/Cart/add_card_details_screen.dart';
import 'package:lenskart/screen/Cart/apply_coupon_screen.dart';
import 'package:lenskart/widgets/commom_widgets.dart';
import 'package:lenskart/widgets/common_appbar.dart';
import 'package:lenskart/widgets/common_button.dart';
import 'package:lenskart/widgets/common_text_widget.dart';
import 'package:lenskart/widgets/common_textfield.dart';

class MakePaymentScreen extends StatelessWidget {
  final List paymentOptionList = ["Credit/Debit Card", "UPI", "Net Banking"];
  final MakePaymentController makePaymentController =
      Get.put(MakePaymentController());
  final TextEditingController codeController = TextEditingController();
  final TextEditingController amountController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: white,
      resizeToAvoidBottomInset: false,
      body: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          Column(
            children: [
              ///AppBar view
              CommonAppBar.commonAppBar(text: "Make Payment"),
              Expanded(
                child: ScrollConfiguration(
                  behavior: MyBehavior(),
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        SizedBox(
                          height: 15,
                        ),
                        Container(
                          decoration: BoxDecoration(
                            color: white,
                            boxShadow: [
                              BoxShadow(
                                color: black1010.withOpacity(0.08),
                                blurRadius: 16,
                              )
                            ],
                          ),
                          padding:
                              EdgeInsets.symmetric(horizontal: 25, vertical: 25),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              TextWidget.poppinsMediumText(
                                  text: "Total (incl. GST)",
                                  fontSize: 16,
                                  color: black4A48),
                              TextWidget.poppinsSemiBoldText(
                                  text: "₹ 3306",
                                  fontSize: 16,
                                  color: appThemeColor),
                            ],
                          ),
                        ),

                        ///promotional discount view
                        promotionalDiscountView(),

                        ///payment options view
                        paymentOptionsView(),
                        SizedBox(
                          height: 20,
                        ),
                        ///store detail view
                        storeDetailView(),
                        SizedBox(
                          height: 20,
                        ),
                        productView(),
                        priceDetailView(),
                        SizedBox(
                          height: 120,
                        )
                      ],
                    ),
                  ),
                ),
              )
            ],
          ),
          bottomView(text: "Place Order", onTap: () {
            Get.to(AddCardDetailsScreen());
          })
        ],
      ),
    );
  }

  Widget promotionalDiscountView() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(left: 25, top: 20),
          child: TextWidget.poppinsSemiBoldText(
              color: black4A48, fontSize: 18, text: "Promotional Discount"),
        ),
        SizedBox(
          height: 15,
        ),
        InkWell(
          onTap: (){
            Get.to(ApplyCouponScreen());
          },
          child: Container(
            decoration: BoxDecoration(color: white, boxShadow: [
              BoxShadow(color: black1010.withOpacity(0.08), blurRadius: 16)
            ]),
            padding: EdgeInsets.symmetric(horizontal: 25, vertical: 17),
            child: Row(
              children: [
                SvgPicture.asset(Images.offerIcon),
                SizedBox(
                  width: 15,
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TextWidget.poppinsSemiBoldText(
                        color: black4A48, fontSize: 12, text: "Apply Coupon"),
                    TextWidget.poppinsRegularText(
                        color: greyA2A7,
                        text: "Check Available Offers",
                        fontSize: 12)
                  ],
                ),
                Spacer(),
                Icon(
                  Icons.arrow_forward_ios,
                  color: appThemeColor,
                  size: 15,
                )
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget paymentOptionsView() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(left: 25, top: 20, bottom: 15),
          child: TextWidget.poppinsSemiBoldText(
              color: black4A48, fontSize: 18, text: "Payment Options"),
        ),
        Container(
          decoration: BoxDecoration(color: white, boxShadow: [
            BoxShadow(color: black.withOpacity(0.08), blurRadius: 16)
          ]),
          child: ListView.builder(
            itemCount: paymentOptionList.length,
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            padding: EdgeInsets.symmetric(horizontal: 25, vertical: 25),
            itemBuilder: (context, index) => Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8.0),
                  child: Obx(
                    () => InkWell(
                      onTap: () {
                        makePaymentController.selectedIndex.value = index;
                      },
                      child: Row(
                        children: [
                          Container(
                            height: 24,
                            width: 24,
                            decoration: BoxDecoration(
                                color: Colors.white,
                                border: Border.all(
                                    color: makePaymentController
                                                .selectedIndex.value ==
                                            index
                                        ? appThemeColor
                                        : black4A48,
                                    width: 1.5),
                                shape: BoxShape.circle),
                            alignment: Alignment.center,
                            child: makePaymentController.selectedIndex.value ==
                                    index
                                ? Container(
                                    height: 13,
                                    width: 13,
                                    decoration: BoxDecoration(
                                        color: appThemeColor,
                                        shape: BoxShape.circle),
                                  )
                                : Container(),
                          ),
                          SizedBox(
                            width: 20,
                          ),
                          TextWidget.poppinsMediumText(
                              color: black4A48,
                              fontSize: 18,
                              text: paymentOptionList[index])
                        ],
                      ),
                    ),
                  ),
                ),
                index == 2
                    ? Container()
                    : Divider(
                        color: greyE0E0,
                        thickness: 1,
                      )
              ],
            ),
          ),
        )
      ],
    );
  }

  Widget storeDetailView() {
    return Container(
      decoration: BoxDecoration(color: white, boxShadow: [
        BoxShadow(color: black1010.withOpacity(0.08), blurRadius: 16)
      ]),
      padding: EdgeInsets.symmetric(horizontal: 25, vertical: 17),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          TextWidget.poppinsMediumText(
              color: black4A48, text: "Have Store Credit?", fontSize: 16),
          MaterialButton(
            onPressed: () {
              dialog();
            },
            height: 40,
            minWidth: 80,
            color: appThemeColor,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10)
            ),
            child: TextWidget.poppinsSemiBoldText(
              fontSize: 14,
              text: "ADD",
              color: white
            ),
          )
        ],
      ),
    );
  }

  Widget productView(){
    return Container(
      decoration: BoxDecoration(color: white, boxShadow: [
        BoxShadow(color: black1010.withOpacity(0.08), blurRadius: 16)
      ]),
      padding: EdgeInsets.symmetric(horizontal: 30, vertical: 30),
      child: Row(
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
    );
  }

  Widget priceDetailView() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 25.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 25,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              TextWidget.poppinsSemiBoldText(
                  fontSize: 18, color: black4A48, text: "Sub Total"),
              TextWidget.poppinsSemiBoldText(
                  fontSize: 18, color: black4A48, text: "₹ 3306"),
            ],
          ),
          Divider(
            color: greyE0E0,
            thickness: 1,
          ),
          SizedBox(
            height: 5,
          ),
          cartCommonRow("Net Amount before tax", "₹ 3000"),
          SizedBox(
            height: 10,
          ),
          cartCommonRow("Tax Collected", "+ ₹ 306"),
          SizedBox(
            height: 10,
          ),
          cartCommonRow("Convenience Fees", "FREE"),
          SizedBox(
            height: 5,
          ),
          Divider(
            color: greyE0E0,
            thickness: 1,
          ),
          SizedBox(
            height: 5,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              TextWidget.poppinsSemiBoldText(
                  fontSize: 18, color: black4A48, text: "Total (incl. GST)"),
              TextWidget.poppinsSemiBoldText(
                  fontSize: 18, color: black4A48, text: "₹ 3306"),
            ],
          )
        ],
      ),
    );
  }


  dialog(){
    return Get.defaultDialog(
      title: "",
      contentPadding: EdgeInsets.zero,
      titlePadding: EdgeInsets.zero,
      backgroundColor: white,
      content: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextWidget.poppinsSemiBoldText(
              color: black4A48,
              fontSize: 20,
              text: "Apply Store Credit"
            ),
            SizedBox(
              height: 15,
            ),
            CommonTextField(hintText: "Enter Code", controller: codeController),
            SizedBox(
              height: 15,
            ),
            Row(
              children: [
                Expanded(child:  CommonTextField(hintText: "Enter Amount", controller: amountController),),
                SizedBox(
                  width: 20,
                ),
                MaterialButton(
                  onPressed: () {
                     Get.back();
                  },
                  height: 40,
                  minWidth: 80,
                  color: appThemeColor,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)
                  ),
                  child: TextWidget.poppinsSemiBoldText(
                      fontSize: 14,
                      text: "Apply",
                      color: white
                  ),
                )
              ],
            ),
            SizedBox(
              height: 15,
            ),
            RichText(text: TextSpan(
              text: "To Check your Store Credit balance,Please ",
              style: TextStyle(
                fontSize: 14,
                color: black4A48,
                fontFamily: poppinsRegularFont
              ),
              children: [
                TextSpan(
                  text: "Click here",
                  style: TextStyle(
                    fontFamily: poppinsMediumFont,
                    color: appThemeColor,
                    fontSize: 14,
                    decoration: TextDecoration.underline
                  )
                )
              ]
            ))

          ],
        ),
      )
    );
  }
}
