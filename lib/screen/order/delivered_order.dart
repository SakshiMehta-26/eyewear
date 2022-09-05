import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lenskart/constants/colors.dart';
import 'package:lenskart/screen/order/order_detail_screen.dart';
import 'package:lenskart/widgets/common_text_widget.dart';

class DeliveredOrder extends StatelessWidget {
  final List<Map> deliveredOrderList = [
    {"id":"4148466455","date":"03 Aug 2022","status":"COD","total":"₹ 3000"},
    {"id":"1489465488","date":"25 Jan 2022","status":"Credit/Debit Card","total":"₹ 1155"},
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: deliveredOrderList.length,
      padding: EdgeInsets.only(left: 17,right: 17,top: 30),
      itemBuilder: (context, index) => Padding(
        padding: const EdgeInsets.only(bottom: 15.0),
        child: InkWell(
          onTap: (){
            Get.to(OrderDetailScreen(orderStatus: "Delivered"));
          },
          child: Container(
          width: Get.width,
          padding: EdgeInsets.symmetric(horizontal: 20,vertical: 18),
          decoration: BoxDecoration(
            color: white,
            boxShadow: [
              BoxShadow(
                color: black.withOpacity(0.10),
                blurRadius: 16
              )
            ]
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextWidget.poppinsMediumText(
                color: black4A48,
                text: "Order ID",
                fontSize: 14
              ),
              TextWidget.poppinsRegularText(
                fontSize: 14,
                color: greyA2A7,
                text: deliveredOrderList[index]["id"]
              ),
              SizedBox(
                height: 18,
              ),
              Row(
                children: [
                  TextWidget.poppinsMediumText(
                      color: black4A48,
                      text: "Order Placed On : ",
                      fontSize: 14
                  ),
                  TextWidget.poppinsRegularText(
                      fontSize: 14,
                      color: greyA2A7,
                      text: deliveredOrderList[index]["date"]
                  ),
                ],
              ),
              SizedBox(
                height: 18,
              ),
              TextWidget.poppinsMediumText(
                  color: black4A48,
                  text: "Payment Status",
                  fontSize: 14
              ),
              Row(
                children: [
                  TextWidget.poppinsRegularText(
                      fontSize: 14,
                      color: greyA2A7,
                      text: deliveredOrderList[index]["status"]
                  ),
                  Spacer(),
                  TextWidget.poppinsSemiBoldText(
                    text: "Total : ",
                    color: black4A48,
                    fontSize: 20
                  ),
                  TextWidget.poppinsMediumText(
                      color: appThemeColor,
                      text: deliveredOrderList[index]["total"],
                      fontSize: 20
                  ),
                ],
              )

            ],
          ),
    ),
        ),
      ),);
  }
}
