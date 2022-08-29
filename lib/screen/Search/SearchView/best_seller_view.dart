import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:lenskart/constants/colors.dart';
import 'package:lenskart/controller/home_controller.dart';
import 'package:lenskart/controller/search_controller.dart';
import 'package:lenskart/widgets/common_button.dart';
import 'package:lenskart/widgets/common_list_view.dart';
import 'package:lenskart/widgets/common_text_widget.dart';

class BestSellerView extends StatefulWidget {
  const BestSellerView({Key? key}) : super(key: key);

  @override
  State<BestSellerView> createState() => _BestSellerViewState();
}

class _BestSellerViewState extends State<BestSellerView> {
  final SearchController searchController = Get.find();



  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              TextWidget.poppinsSemiBoldText(
                  text: "Best Sellers",
                  color: black4A48,
                  fontSize: 16
              ),
              TextWidget.poppinsRegularText(
                  text: "View All",
                  color: appThemeColor,
                  fontSize: 14
              )
            ],
          ),
        ),
        CommonListView(list: searchController.bestSellerList,)
      ],
    );
  }
}
