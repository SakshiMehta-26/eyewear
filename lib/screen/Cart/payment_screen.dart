import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lenskart/constants/colors.dart';
import 'package:lenskart/constants/images.dart';
import 'package:lenskart/screen/Cart/track_your_order_screen.dart';
import 'package:lenskart/widgets/commom_widgets.dart';
import 'package:lenskart/widgets/common_button.dart';
import 'package:lenskart/widgets/common_text_widget.dart';

class PaymentScreen extends StatelessWidget {
  const PaymentScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: white,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(Images.paymentIcon,height: 100,width: 100,),
              SizedBox(
                height: 20,
              ),
              TextWidget.poppinsSemiBoldText(
                text: "Payment Successful",
                color: black4A48,
                fontSize: 20
              ),
              SizedBox(
                height: 15,
              ),
              TextWidget.poppinsRegularText(
                text: "Your payment has been processed! Details of transaction are included below",
                fontSize: 14,
                color: greyA2A7,
                textAlign: TextAlign.center
              ),
              SizedBox(
                height: 10,
              ),
              Divider(
                color: greyE0E0,
                thickness: 1,
              ),
              SizedBox(
                height: 15,
              ),
              cartCommonRow("Total Amount Paid", "₹ 3000"),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 10.0),
                child: Divider(
                  color: greyE0E0,
                  thickness: 1,
                ),
              ),
              cartCommonRow("Payed By", "Card"),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 10.0),
                child: Divider(
                  color: greyE0E0,
                  thickness: 1,
                ),
              ),
              cartCommonRow("Transaction Date", "03 Aug 2022, 09:39 AM"),
              SizedBox(
                height: 79,
              ),
              CommonButton(onTap: (){
                Get.to(TrackOrderScreen());
              },text: "Track Your Order",)
            ],
          ),
        ),
      ),
    );
  }
}
