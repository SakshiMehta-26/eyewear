import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:lenskart/constants/colors.dart';
import 'package:lenskart/controller/home_controller.dart';
import 'package:lenskart/screen/Product/product_detail_screen.dart';
import 'package:lenskart/widgets/common_button.dart';
import 'package:lenskart/widgets/common_list_view.dart';
import 'package:lenskart/widgets/common_text_widget.dart';

class RecommendationsView extends StatelessWidget {
  final List recommendedCategoryList = ["Bestsellers", "New Arrivals"];
  final HomeController homeController = Get.find();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 18, bottom: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.only(left: 25, bottom: 25),
            child: TextWidget.poppinsSemiBoldText(
                text: "Our Recommendations", fontSize: 16, color: black4A48),
          ),
          GetBuilder<HomeController>(
            init: HomeController(),
            builder: (controller) => SizedBox(
              height: 24,
              child: ListView.builder(
                padding: EdgeInsets.only(left: 25),
                itemCount: recommendedCategoryList.length,
                scrollDirection: Axis.horizontal,
                physics: NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) => Padding(
                  padding: const EdgeInsets.only(right: 30),
                  child: InkWell(
                    onTap: () {
                      controller.onIndexChange(index);
                    },
                    child: Column(
                      children: [
                        TextWidget.poppinsMediumText(
                            text: recommendedCategoryList[index],
                            color: controller.selectedIndex == index
                                ? appThemeColor
                                : black4A48,
                            fontSize: 14),
                        controller.selectedIndex == index
                            ? Container(
                          height: 2,
                          width: 23,
                          color: appThemeColor,
                        )
                            : Container()
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
          CommonListView(list: homeController.recommendedProductList)
        ],
      ),
    );
  }
}
