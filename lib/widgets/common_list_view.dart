import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:lenskart/constants/colors.dart';
import 'package:lenskart/screen/Product/product_detail_screen.dart';
import 'package:lenskart/widgets/common_button.dart';
import 'package:lenskart/widgets/common_text_widget.dart';

class CommonListView extends StatelessWidget {
  final dynamic list;

  CommonListView({this.list});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 190,
      child: ScrollConfiguration(
        behavior: MyBehavior(),
        child: ListView.builder(
          itemCount: list.length,
          padding: EdgeInsets.only(left: 25, top: 15, bottom: 15, right: 10),
          shrinkWrap: true,
          scrollDirection: Axis.horizontal,
          itemBuilder: (context, index) => Padding(
            padding: const EdgeInsets.only(right: 15.0),
            child: InkWell(
              onTap: () {
                Get.to(ProductDetailScreen());
              },
              child: Container(
                height: 180,
                width: 130,
                decoration: BoxDecoration(
                    color: white,
                    borderRadius: BorderRadius.circular(8),
                    boxShadow: [
                      BoxShadow(color: black.withOpacity(0.08), blurRadius: 16),
                    ]),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(
                      list[index]["image"],
                      height: 38,
                      width: 100,
                    ),
                    SizedBox(
                      height: 12,
                    ),
                    SizedBox(
                      height: 24,
                      child: ListView.builder(
                        shrinkWrap: true,
                        scrollDirection: Axis.horizontal,
                        padding: EdgeInsets.only(left: 15),
                        physics: NeverScrollableScrollPhysics(),
                        itemCount: list[index]["list"].length,
                        itemBuilder: (context, index2) => Padding(
                          padding: const EdgeInsets.only(right: 15.0),
                          child: Obx(
                            () => InkWell(
                                onTap: () {
                                  list[index]["selectedIndex"].value = index2;
                                },
                                child:
                                    list[index]["selectedIndex"].value == index2
                                        ? Container(
                                            height: 24,
                                            width: 24,
                                            decoration: BoxDecoration(
                                                color: Colors.white,
                                                shape: BoxShape.circle,
                                                border: Border.all(
                                                    color: black4A48,
                                                    width: 0.75)),
                                            alignment: Alignment.center,
                                            child: SvgPicture.asset(
                                                list[index]["list"][index2]),
                                          )
                                        : SvgPicture.asset(
                                            list[index]["list"][index2])),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 12,
                    ),
                    TextWidget.poppinsMediumText(
                        color: black4A48,
                        text: list[index]["text"],
                        fontSize: 12),
                    SizedBox(
                      height: 5,
                    ),
                    TextWidget.poppinsMediumText(
                        color: black4A48,
                        text: list[index]["price"],
                        fontSize: 12),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
