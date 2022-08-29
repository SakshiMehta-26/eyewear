import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lenskart/constants/colors.dart';
import 'package:lenskart/controller/home_controller.dart';
import 'package:lenskart/widgets/common_grid.dart';
import 'package:lenskart/widgets/common_text_widget.dart';

class CategoryView extends StatelessWidget {
  final HomeController homeController = Get.find();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: Get.width,
      decoration: BoxDecoration(color: white, boxShadow: [
        BoxShadow(
            color: black.withOpacity(0.08),
            blurRadius: 16,
            offset: Offset(0, 4))
      ]),
      child: Column(
        children: [
          Align(
            alignment: Alignment.topLeft,
            child: TabBar(
              tabs: homeController.myTabs,
              padding: EdgeInsets.only(left: 15),
              isScrollable: true,
              unselectedLabelColor: black4A48,
              labelStyle:
              TextStyle(fontFamily: poppinsMediumFont, fontSize: 18),
              unselectedLabelStyle:
              TextStyle(fontFamily: poppinsMediumFont, fontSize: 18),
              labelColor: appThemeColor,
              controller: homeController.controller,
              indicatorSize: TabBarIndicatorSize.label,
              indicatorColor: appThemeColor,
              indicatorWeight: 2,
            ),
          ),
          CommonGridWidget(list: homeController.categoryList,)
        ],
      ),
    );
  }
}
