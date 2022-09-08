import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lenskart/constants/colors.dart';
import 'package:lenskart/constants/images.dart';
import 'package:lenskart/controller/cart_controller.dart';
import 'package:lenskart/screen/Cart/payment_screen.dart';
import 'package:lenskart/widgets/commom_widgets.dart';
import 'package:lenskart/widgets/common_appbar.dart';
import 'package:lenskart/widgets/common_button.dart';
import 'package:lenskart/widgets/common_text_widget.dart';
import 'package:lenskart/widgets/common_textfield.dart';

class AddCardDetailsScreen extends StatelessWidget {
  final AddCardDetailController addCardDetailController =
      Get.put(AddCardDetailController());
  final TextEditingController cardName = TextEditingController();
  final TextEditingController cardNumber = TextEditingController();
  final TextEditingController month = TextEditingController();
  final TextEditingController year = TextEditingController();
  final TextEditingController cvv = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: white,
      body: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          Column(
            children: [
              ///App Bar View
              CommonAppBar.commonAppBar(text: "Add Card Details"),
              Expanded(
                child: ScrollConfiguration(
                  behavior: MyBehavior(),
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        ///Enter Details view
                        enterDetailsView(),

                        ///Banner view
                        bannerView(),

                        ///Price detail view
                        priceDetailView()
                      ],
                    ),
                  ),
                ),
              )
            ],
          ),
          bottomView()
        ],
      ),
    );
  }

  Widget enterDetailsView() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 25.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 20,
          ),
          TextWidget.poppinsSemiBoldText(
              text: "Enter Details", fontSize: 18, color: black4A48),
          SizedBox(
            height: 15,
          ),
          CommonTextField(hintText: "Name on Card", controller: cardName),
          SizedBox(
            height: 15,
          ),
          CommonTextField(hintText: "Card Number", controller: cardNumber),
          SizedBox(
            height: 15,
          ),
          Row(
            children: [
              Expanded(
                  child: CommonTextField(
                hintText: "MM",
                controller: month,
              )),
              SizedBox(
                width: 12,
              ),
              Expanded(
                  child: CommonTextField(
                hintText: "yy",
                controller: month,
              )),
              SizedBox(
                width: 12,
              ),
              Expanded(
                  child: CommonTextField(
                hintText: "cvv",
                controller: month,
              )),
            ],
          ),
          SizedBox(
            height: 30,
          ),
          Row(
            children: [
              Obx(
                () => InkWell(
                  onTap: () {
                    addCardDetailController.isChecked.value =
                        !addCardDetailController.isChecked.value;
                  },
                  child: Container(
                    height: 20,
                    width: 20,
                    decoration: BoxDecoration(
                      color: white,
                      border: Border.all(color: black4A48, width: 1),
                      borderRadius: BorderRadius.circular(5),
                    ),
                    alignment: Alignment.centerLeft,
                    child: addCardDetailController.isChecked.value
                        ? Icon(
                            Icons.check,
                            color: black4A48,
                            size: 15,
                          )
                        : Container(),
                  ),
                ),
              ),
              SizedBox(
                width: 15,
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextWidget.poppinsRegularText(
                      text: "Secure this card as per RBI guidelines",
                      color: black4A48,
                      fontSize: 14),
                  Text(
                    "Learn More",
                    style: TextStyle(
                        fontSize: 14,
                        color: appThemeColor,
                        fontFamily: poppinsMediumFont,
                        decoration: TextDecoration.underline),
                  )
                ],
              )
            ],
          )
        ],
      ),
    );
  }

  Widget bannerView() {
    return Padding(
      padding: const EdgeInsets.only(top: 20, bottom: 25),
      child: Image.asset(
        Images.productDetailBanner,
        width: Get.width,
        height: 40,
        fit: BoxFit.cover,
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
          ),
          SizedBox(
            height: 120,
          )
        ],
      ),
    );
  }

  Widget bottomView() {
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
          padding: const EdgeInsets.only(left: 25.0, right: 25, top: 15),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                children: [
                  TextWidget.poppinsSemiBoldText(
                      color: black4A48, fontSize: 18, text: "₹ 3306"),
                  SizedBox(
                    height: 5,
                  ),
                  Text(
                    "View Details",
                    style: TextStyle(
                        fontSize: 14,
                        color: appThemeColor,
                        fontFamily: poppinsMediumFont),
                  )
                ],
              ),
              MaterialButton(
                onPressed: () {
                  Get.to(PaymentScreen());
                },
                color: appThemeColor,
                height: 50,
                minWidth: 145,
                child: TextWidget.poppinsMediumText(
                    color: white, fontSize: 16, text: "Place Order"),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10)),
              )
            ],
          )),
    );
  }
}
