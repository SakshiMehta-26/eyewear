import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:lenskart/constants/colors.dart';
import 'package:lenskart/controller/home_controller.dart';
import 'package:lenskart/controller/search_controller.dart';
import 'package:lenskart/screen/Product/product_listview_screen.dart';
import 'package:lenskart/widgets/common_button.dart';
import 'package:lenskart/widgets/common_list_view.dart';
import 'package:lenskart/widgets/common_text_widget.dart';

class RecentlyView extends StatefulWidget {
  @override
  State<RecentlyView> createState() => _RecentlyViewState();
}

class _RecentlyViewState extends State<RecentlyView> {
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
                  text: "Recently Viewed", color: black4A48, fontSize: 16),
              InkWell(
                onTap: () {
                  Get.to(ProductListViewScreen());
                },
                child: TextWidget.poppinsRegularText(
                    text: "View All", color: appThemeColor, fontSize: 14),
              )
            ],
          ),
        ),
        CommonListView(list: searchController.recentViewList,)
      ],
    );
  }
}
