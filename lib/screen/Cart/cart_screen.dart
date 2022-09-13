import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:lenskart/constants/colors.dart';
import 'package:lenskart/constants/images.dart';
import 'package:lenskart/controller/cart_controller.dart';
import 'package:lenskart/screen/Cart/apply_coupon_screen.dart';
import 'package:lenskart/screen/Cart/select_address_screen.dart';
import 'package:lenskart/widgets/commom_widgets.dart';
import 'package:lenskart/widgets/common_appbar.dart';
import 'package:lenskart/widgets/common_button.dart';
import 'package:lenskart/widgets/common_text_widget.dart';

class CartScreen extends StatelessWidget {
  final CartController cartController = Get.put(CartController());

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
              ///Appbar view
              CommonAppBar.commonAppBar(text: "Cart"),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      SizedBox(
                        height: 15,
                      ),

                      ///productView
                      productView(),
                      SizedBox(
                        height: 10,
                      ),

                      ///coupon view
                      couponView(),
                      SizedBox(
                        height: 15,
                      ),

                      ///price detail view
                      priceDetailView(),
                      SizedBox(
                        height: 120,
                      ),
                    ],
                  ),
                ),
              )
            ],
          ),
          ///bottomView
          bottomView(text: "Select Address",onTap: (){
            Get.to(SelectAddressScreen());
          })
        ],
      ),
    );
  }

  Widget productView() {
    return Container(
      decoration: BoxDecoration(color: white, boxShadow: [
        BoxShadow(color: black1010.withOpacity(0.08), blurRadius: 16)
      ]),
      padding: EdgeInsets.symmetric(horizontal: 30, vertical: 25),
      child: Row(
        children: [
          Column(
            children: [
              Image.asset(
                Images.recommendedListImage5,
                width: 120,
              ),
              SizedBox(
                height: 20,
              ),
              Row(
                children: [
                  InkWell(
                    onTap: () {
                      if (cartController.count.value > 1) {
                        cartController.count.value--;
                      }
                    },
                    child: Container(
                      height: 22,
                      width: 22,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                          color: appThemeColor,
                          borderRadius: BorderRadius.circular(6)),
                      child: Icon(Icons.remove, color: white,size: 20,),
                    ),
                  ),
                  SizedBox(
                    width: 20,
                  ),
                  Obx(
                    () => TextWidget.poppinsSemiBoldText(
                        color: black4A48,
                        text: cartController.count.value.toString(),
                        fontSize: 18),
                  ),
                  SizedBox(
                    width: 20,
                  ),
                  InkWell(
                    onTap: () {
                      cartController.count.value++;
                    },
                    child: Container(
                      height: 22,
                      width: 22,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                          color: appThemeColor,
                          borderRadius: BorderRadius.circular(6)),
                      child: Icon(Icons.add, color: white,size: 20,),
                    ),
                  ),
                ],
              )
            ],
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
              ),
              TextWidget.poppinsRegularText(
                  text: "Tortoise Full Rim Wayfarer",
                  fontSize: 12,
                  color: black4A48),
              TextWidget.poppinsRegularText(
                  text: "Frame Width: 139 mm", fontSize: 12, color: greyA2A7),
              TextWidget.poppinsRegularText(
                  text: "Frame Size: Wide", fontSize: 12, color: greyA2A7),
              SizedBox(
                height: 15,
              ),
              Row(
                children: [
                  TextWidget.poppinsRegularText(
                      text: "Good | 83 ratings",
                      fontSize: 12,
                      color: black4A48),
                  SizedBox(
                    width: 15,
                  ),
                  Container(
                    height: 20,
                    width: 40,
                    decoration: BoxDecoration(
                        color: appThemeColor,
                        borderRadius: BorderRadius.circular(5)),
                    alignment: Alignment.center,
                    child: TextWidget.poppinsSemiBoldText(
                        color: white, fontSize: 12, text: "4.0"),
                  ),
                ],
              )
            ],
          )
        ],
      ),
    );
  }

  Widget couponView() {
    return InkWell(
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
                    color: greyA2A7, text: "Check Available Offers", fontSize: 12)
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
    );
  }

  Widget priceDetailView() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 25.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextWidget.poppinsSemiBoldText(
              fontSize: 18, color: black4A48, text: "Price Details"),
          Divider(
            color: greyE0E0,
            thickness: 1,
          ),
          SizedBox(
            height: 5,
          ),
          cartCommonRow("Total VIP Price", "₹ 3000"),
          SizedBox(
            height: 10,
          ),
          cartCommonRow("Tax", "+ ₹ 306"),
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


}
