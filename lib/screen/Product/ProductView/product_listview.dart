import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:lenskart/constants/colors.dart';
import 'package:lenskart/constants/images.dart';
import 'package:lenskart/controller/product_controller.dart';
import 'package:lenskart/controller/search_controller.dart';
import 'package:lenskart/screen/Product/product_detail_screen.dart';
import 'package:lenskart/widgets/common_text_widget.dart';

class ProductListView extends StatelessWidget {
  final ProductController productController = Get.find();

  commonListView(list)=>ListView.builder(
    itemCount: list.length,
    shrinkWrap: true,
    padding: EdgeInsets.zero,
    physics: NeverScrollableScrollPhysics(),
    itemBuilder: (context, index) => InkWell(
      onTap: (){
        Get.to(ProductDetailScreen());
      },
      child: Container(
        height: 308,
        width: Get.width,
        decoration: BoxDecoration(color: white, boxShadow: [
          BoxShadow(color: black1010.withOpacity(0.10), blurRadius: 16)
        ]),
        child: Column(
          children: [
            Align(
              alignment: Alignment.topLeft,
              child: Container(
                height: 40,
                width: 85,
                decoration: BoxDecoration(
                    color: appThemeColor,
                    borderRadius: BorderRadius.only(
                        bottomRight: Radius.circular(15))),
                alignment: Alignment.center,
                child: TextWidget.poppinsSemiBoldText(
                    color: white, fontSize: 16, text: "SALE"),
              ),
            ),
            SizedBox(
              height: 20,
            ),
            Image.asset(
              list[index]["image"],
              height: 77,
              width: 235,
            ),
            SizedBox(
              height: 33,
            ),
            SizedBox(
              height: 24,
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
                              border: Border.all(color: black4A48,width: 0.75)
                          ),
                          alignment: Alignment.center,
                          child: SvgPicture.asset(list[index]["list"][index2]),
                        ):SvgPicture.asset(list[index]["list"][index2])),
                  ),
             /*     child: InkWell(
                      onTap: () {
                        // controller.onColorChange(index2,homeController.recommendedProductList[index2]["index"]);
                      },
                      child: SvgPicture.asset(list[index]["list"][index2])),*/
                ),
              ),
            ),
            SizedBox(
              height: 23,
            ),
            TextWidget.poppinsMediumText(
                color: black4A48,
                text: list[index]["text"],
                fontSize: 20),
            SizedBox(
              height: 10,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 25.0),
                  child: Icon(
                    Icons.favorite_outline,
                    color: white,
                    size: 25,
                  ),
                ),
                Spacer(),
                TextWidget.poppinsMediumText(
                    color: black4A48,
                    text: list[index]["price"],
                    fontSize: 20),
                Spacer(),
                Padding(
                  padding: const EdgeInsets.only(right: 25.0),
                  child: Icon(
                    Icons.favorite_outline,
                    color: black4A48,
                    size: 25,
                  ),
                )
              ],
            )
          ],
        ),
      ),
    ),
  );

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        commonListView(productController.productList1),
        ///banner view
        banner2View(),
        commonListView(productController.productList2),
        banner3View(),
        commonListView(productController.productList1),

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
