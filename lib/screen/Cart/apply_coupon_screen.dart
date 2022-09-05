import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lenskart/constants/colors.dart';
import 'package:lenskart/widgets/common_appbar.dart';
import 'package:lenskart/widgets/common_text_widget.dart';

class ApplyCouponScreen extends StatelessWidget {
  final TextEditingController couponController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: white,
      body: Column(
        children: [
          ///appBar view
          CommonAppBar.commonAppBar(text: "Apply Coupon"),
          Expanded(
            child: Column(
              children: [
                SizedBox(
                  height: 15,
                ),

                ///Apply coupon view
                applyCouponView(),

                ///Available coupons
                availableCouponView()
              ],
            ),
          )
        ],
      ),
    );
  }

  applyCouponView() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 25, vertical: 15),
      width: Get.width,
      decoration: BoxDecoration(color: white, boxShadow: [
        BoxShadow(color: black1010.withOpacity(0.08), blurRadius: 16)
      ]),
      child: TextFormField(
        cursorColor: black4A48,
        controller: couponController,
        decoration: InputDecoration(
          border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(5),
              borderSide: BorderSide(color: whiteD9D9)),
          enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(5),
              borderSide: BorderSide(color: whiteD9D9)),
          disabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(5),
              borderSide: BorderSide(color: whiteD9D9)),
          hintText: "Enter Coupon Code",
          isDense: true,
          hintStyle: TextStyle(
              color: greyA2A7, fontSize: 14, fontFamily: poppinsMediumFont),
          suffixIcon: Padding(
            padding: const EdgeInsets.only(top: 12.0, right: 10),
            child: Text(
              "Apply",
              style: TextStyle(
                  fontFamily: poppinsMediumFont,
                  fontSize: 14,
                  color: appThemeColor),
            ),
          ),
        ),
      ),
    );
  }

  availableCouponView() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 25.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 20,
          ),
          TextWidget.poppinsSemiBoldText(
              color: black4A48, fontSize: 18, text: "Available Coupons"),
          SizedBox(
            height: 15,
          ),
          Container(
            decoration: BoxDecoration(
              color: white,
              boxShadow: [
                BoxShadow(color: black.withOpacity(0.08), blurRadius: 16)
              ],
              borderRadius: BorderRadius.circular(5),
            ),
            padding: EdgeInsets.symmetric(vertical: 35, horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    MaterialButton(
                      onPressed: () {},
                      color: black4A48.withOpacity(0.10),
                      child: TextWidget.poppinsMediumText(
                          color: black4A48, text: "SINGLE", fontSize: 14),
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                          side: BorderSide(color: whiteD9D9, width: 1.5),
                          borderRadius: BorderRadius.circular(5)),
                      height: 39,
                      minWidth: 80,
                    ),
                    MaterialButton(
                      onPressed: () {},
                      color: appThemeColor,
                      child: TextWidget.poppinsMediumText(
                          color: white, text: "Apply", fontSize: 14),
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(5)),
                      height: 39,
                      minWidth: 80,
                    )
                  ],
                ),
                SizedBox(
                  height: 39,
                ),
                TextWidget.poppinsMediumText(
                    color: black4A48,
                    fontSize: 16,
                    text: "EXTRA 25% OFF ON SINGLE PRODUCT"),
                TextWidget.poppinsMediumText(
                    text:
                        "Use voucher SINGLE & get Extra 25% off on single product!",
                    fontSize: 14,
                    color: greyA2A7),
                SizedBox(
                  height: 15,
                ),
                Text(
                  "Terms & Conditions",
                  style: TextStyle(
                    color: appThemeColor,
                    fontSize: 14,
                    fontFamily: poppinsMediumFont,
                    decoration: TextDecoration.underline
                  ),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}
