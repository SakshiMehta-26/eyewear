import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:lenskart/constants/colors.dart';
import 'package:lenskart/constants/images.dart';
import 'package:lenskart/controller/product_controller.dart';
import 'package:lenskart/screen/Product/product_detail_screen.dart';
import 'package:lenskart/widgets/common_text_widget.dart';

class ProductGridView extends StatelessWidget {
  final ProductController productController = Get.find();

  commonGridView(list)=>LayoutBuilder(
    builder: (context, constraints) => GridView.count(
      padding: EdgeInsets.only(left: 20, right: 20, top: 30, bottom: 25),
      childAspectRatio: MediaQuery.of(context).size.aspectRatio * 3 / 1.8,
      shrinkWrap: true,
      crossAxisCount: 2,
      crossAxisSpacing: 20,
      mainAxisSpacing: 20,
      physics: NeverScrollableScrollPhysics(),
      children: List.generate(
        list.length,
            (index) => InkWell(
              onTap: (){
                Get.to(ProductDetailScreen());
              },
              child: Container(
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
                  height: 20,
                  child: ListView.builder(
                    shrinkWrap: true,
                    scrollDirection: Axis.horizontal,
                    padding: EdgeInsets.only(left: 15),
                    physics: NeverScrollableScrollPhysics(),
                    itemCount:
                    list[index]["list"].length,
                    itemBuilder: (context, index2) => Padding(
                      padding: const EdgeInsets.only(right: 15.0),
                      child: Obx(
                            ()=> InkWell(
                            onTap: () {
                              list[index]["selectedIndex"].value=index2;
                            },
                            child: list[index]["selectedIndex"].value==index2?Container(
                              height: 24,
                              width: 24,
                              decoration: BoxDecoration(
                                  color: Colors.white,
                                  shape: BoxShape.circle,
                                  border: Border.all(color: black4A48,width: 0.75),

                              ),
                              alignment: Alignment.center,
                              child: SvgPicture.asset(list[index]["list"][index2]),
                            ):SvgPicture.asset(list[index]["list"][index2])),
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
      ).toList(),
    ),
  );

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        commonGridView(productController.gridList1),
        ///Banner view
        banner2View(),
        commonGridView(productController.gridList2),
        ///banner view
        banner3View(),
        commonGridView(productController.gridList1)
      ],
    );
  }


  Widget banner2View() {
    return Image.asset(
      Images.webBanner,
      height: 101,
      width: Get.width,
      fit: BoxFit.cover,
    );
  }

  Widget banner3View() {
    return Image.asset(
      Images.homeBanner3,
      height: 101,
      width: Get.width,
      fit: BoxFit.cover,
    );
  }
}
