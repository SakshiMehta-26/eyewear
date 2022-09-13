import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lenskart/constants/colors.dart';
import 'package:lenskart/controller/search_controller.dart';
import 'package:lenskart/screen/Product/product_listview_screen.dart';
import 'package:lenskart/widgets/common_text_widget.dart';

class TopSearchView extends StatelessWidget {
  final SearchController searchController = Get.find();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 25.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextWidget.poppinsSemiBoldText(
              color: black4A48, fontSize: 16, text: "Top Searches"),
          LayoutBuilder(
            builder: (context, constraints) => GridView.count(
              childAspectRatio:
                  Get.width>400?MediaQuery.of(context).size.aspectRatio * 3 / 1.7:MediaQuery.of(context).size.aspectRatio * 3 / 2.3,
              shrinkWrap: true,
              crossAxisCount: 3,
              crossAxisSpacing: 12.5,
              mainAxisSpacing: 12,
              padding: EdgeInsets.only(top: 20,bottom: 20),
              physics: NeverScrollableScrollPhysics(),
              children: List.generate(
                  searchController.topSearchList.length,
                  (index) => Column(
                        children: [
                          InkWell(
                            onTap: () {
                              Get.to(ProductListViewScreen());
                            },
                            child: Image.asset(
                              searchController.topSearchList[index]["image"],
                              height: 100,
                              width: 100,
                            ),
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          TextWidget.poppinsMediumText(
                            text: searchController.topSearchList[index]["text"],
                            fontSize: 9,
                            color: black4A48,
                            textAlign: TextAlign.center,
                          )
                        ],
                      )).toList(),
            ),
          )
        ],
      ),
    );
  }
}
