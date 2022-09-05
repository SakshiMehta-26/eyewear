import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lenskart/constants/colors.dart';
import 'package:lenskart/controller/order_controller.dart';
import 'package:lenskart/screen/order/cancelled_order.dart';
import 'package:lenskart/screen/order/delivered_order.dart';
import 'package:lenskart/screen/order/processing_order.dart';
import 'package:lenskart/widgets/common_appbar.dart';
import 'package:lenskart/widgets/common_button.dart';
import 'package:lenskart/widgets/common_text_widget.dart';

class MyOrderScreen extends StatelessWidget {
  final OrderController orderController = Get.put(OrderController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: white,
      body: Column(
        children: [
          ///AppBar view
          CommonAppBar.commonAppBar(text: "My Orders"),
          Expanded(
            child: Column(
              children: [
                SizedBox(
                  height: 25,
                ),
                TabBar(
                  tabs: orderController.myTabs,
                  unselectedLabelColor: black4A48,
                  labelStyle:
                      TextStyle(fontSize: 14, fontFamily: poppinsSemiBoldFont),
                  unselectedLabelStyle:
                      TextStyle(fontSize: 14, fontFamily: poppinsMediumFont),
                  labelColor: appThemeColor,
                  controller: orderController.controller,
                  indicatorColor: appThemeColor,
                  indicatorSize: TabBarIndicatorSize.label,
                  indicatorWeight: 2.5,
                ),
                Expanded(
                  child: ScrollConfiguration(
                    behavior: MyBehavior(),
                    child: TabBarView(
                      controller: orderController.controller,
                      children: [
                        DeliveredOrder(),
                        ProcessingOrder(),
                        CancelledOrder()
                      ],
                    ),
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
