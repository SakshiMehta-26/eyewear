import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lenskart/constants/colors.dart';
import 'package:lenskart/screen/Cart/track_your_order_screen.dart';
import 'package:lenskart/widgets/commom_widgets.dart';
import 'package:lenskart/widgets/common_appbar.dart';
import 'package:lenskart/widgets/common_button.dart';
import 'package:lenskart/widgets/common_text_widget.dart';

class OrderDetailScreen extends StatelessWidget {
  final String orderStatus;

  OrderDetailScreen({required this.orderStatus});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: white,
      body: Column(
        children: [
          ///AppBar view
          CommonAppBar.commonAppBar(text: "Order Details"),
          Expanded(
            child: Column(
              children: [
                SizedBox(
                  height: 25,
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 17.5),
                  child: Container(
                    decoration: BoxDecoration(
                      color: white,
                      borderRadius: BorderRadius.circular(8),
                      boxShadow: [
                        BoxShadow(
                          color: black.withOpacity(0.17),
                          blurRadius: 4,
                          offset: Offset(0,1)
                        )
                      ]
                    ),
                    width: Get.width,
                    padding: EdgeInsets.only(left: 20,right: 20,top: 18,bottom: 20),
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
                            text: "4148466455"
                        ),
                        SizedBox(
                          height: 15,
                        ),
                        orderDetailRichTextBox(
                          text: "Order Placed On : ",
                          text2: "03 Aug 2022"
                        ),
                        SizedBox(
                          height: 15,
                        ),
                        orderDetailRichTextBox(
                            text: "Quantity : ",
                            text2: "01"
                        ),
                        SizedBox(
                          height: 15,
                        ),
                        orderDetailRichTextBox(
                            text: "Name : ",
                            text2: "Jack Aranda"
                        ),
                        SizedBox(
                          height: 15,
                        ),
                        orderDetailRichTextBox(
                            text: "Mobile No : ",
                            text2: "+91 12345 67890"
                        ),
                        SizedBox(
                          height: 15,
                        ),
                        orderDetailRichTextBox(
                            text: "Address : ",
                            text2: "603, idea2code, 6th Flore Subh -Sqwer, Near Kabir mandir B.R.T.S Station, Lal Darvaja, Surat - 395008 Gujarat, IN"
                        ),
                        SizedBox(
                          height: 15,
                        ),
                        TextWidget.poppinsMediumText(
                            color: black4A48,
                            text: "Payment Status",
                            fontSize: 14
                        ),
                        Row(
                          children: [
                            TextWidget.poppinsSemiBoldText(
                                fontSize: 14,
                                color: orderStatus=="Cancelled"?pinkE012:appThemeColor,
                                text: orderStatus=="Delivered"?"COD":orderStatus=="Processing"?"COD - Pending":"Cancelled"
                            ),
                            Spacer(),
                            TextWidget.poppinsSemiBoldText(
                                text: "Total : ",
                                color: black4A48,
                                fontSize: 20
                            ),
                            TextWidget.poppinsMediumText(
                                color: orderStatus=="Cancelled"?pinkE012:appThemeColor,
                                text: "₹ 3000",
                                fontSize: 20
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                Spacer(),
                orderStatus=="Processing"?Padding(
                  padding: const EdgeInsets.only(left: 25.0,right: 25.0,bottom: 55),
                  child: CommonButton(
                    onTap: (){
                      Get.to(TrackOrderScreen());
                    },
                    text: "Track Your Order",
                  ),
                ):Container()
              ],
            ),
          )
        ],
      ),
    );
  }
}
