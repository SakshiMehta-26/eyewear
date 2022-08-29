import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lenskart/constants/colors.dart';
import 'package:lenskart/constants/images.dart';
import 'package:lenskart/screen/Cart/cart_screen.dart';
import 'package:lenskart/widgets/common_appbar.dart';
import 'package:lenskart/widgets/common_button.dart';
import 'package:lenskart/widgets/common_text_widget.dart';

class PrescriptionDetailScreen extends StatelessWidget {
  final List<Map> prescriptionDetailList = [
    {
      "image": Images.prescriptionDetailListImage1,
      "text": "You can submit prescription after placing your order"
    },
    {
      "image": Images.prescriptionDetailListImage2,
      "text":
          "Please submit your prescription within 10 days of placing your order"
    },
    {
      "image": Images.prescriptionDetailListImage3,
      "text":
          "Our optical experts will be in touch with you to help you with your prescription"
    },
    {
      "image": Images.prescriptionDetailListImage4,
      "text":
          "If, for some reason, you are not able to submit your prescription, we will refund your entire payment amount"
    },
  ];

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
              ///AppBAr view
              CommonAppBar.commonAppBar(text: "Prescription Details"),

              ///center View
              centerView(),
            ],
          ),
          bottomView()
        ],
      ),
    );
  }

  Widget centerView() {
    return ScrollConfiguration(
      behavior: MyBehavior(),
      child: ListView.builder(
        itemCount: prescriptionDetailList.length,
        shrinkWrap: true,
        padding: EdgeInsets.only(top: 20, left: 20, right: 20),
        itemBuilder: (context, index) => Padding(
          padding: const EdgeInsets.only(bottom: 25.0),
          child: Row(
            children: [
              Image.asset(
                prescriptionDetailList[index]["image"],
                height: 55,
                width: 55,
              ),
              SizedBox(
                width: 15,
              ),
              Expanded(
                child: TextWidget.poppinsMediumText(
                  text: prescriptionDetailList[index]["text"],
                  color: black4A48,
                  fontSize: 14,
                ),
              )
            ],
          ),
        ),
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
        padding: const EdgeInsets.symmetric(horizontal: 25.0),
        child: CommonButton(
          onTap: () {
            Get.to(CartScreen());
          },
          text: "Proceed to cart",
        ),
      ),
    );
  }
}
