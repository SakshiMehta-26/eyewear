import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lenskart/constants/colors.dart';
import 'package:lenskart/controller/home_controller.dart';
import 'package:lenskart/widgets/common_grid.dart';
import 'package:lenskart/widgets/common_text_widget.dart';

class PopularCategoryView extends StatelessWidget {
  final HomeController homeController = Get.find();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(left: 20,top: 20),
          child: TextWidget.poppinsSemiBoldText(
              text: "Popular Categories",
              fontSize: 16,
              color: black4A48
          ),
        ),
        CommonGridWidget(list: homeController.popularCategoryList),
      ],
    );
  }
}
