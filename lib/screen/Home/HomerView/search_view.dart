import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lenskart/constants/colors.dart';
import 'package:lenskart/controller/home_controller.dart';
import 'package:lenskart/screen/Product/product_detail_screen.dart';
import 'package:lenskart/screen/Search/search_screen.dart';
import 'package:lenskart/widgets/common_button.dart';
import 'package:lenskart/widgets/common_text_widget.dart';

class SearchView extends StatelessWidget {
  final HomeController homeController = Get.find();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: Get.width,
      decoration: BoxDecoration(color: white, boxShadow: [
        BoxShadow(
            color: black.withOpacity(0.10),
            blurRadius: 16,
            offset: Offset(0, 4))
      ]),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 20),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25),
              child: InkWell(
                onTap: (){
                  Get.to(SearchScreen());
                },
                child: Container(
                  // height: 50,
                  // width: Get.width,
                  decoration: BoxDecoration(
                      color: white,
                      borderRadius: BorderRadius.circular(10),
                      boxShadow: [
                        BoxShadow(
                          color: black1010.withOpacity(0.10),
                          blurRadius: 16,
                        )
                      ]),
                  child: TextFormField(
                    enabled: false,
                      cursorColor: black4A48,
                      style: TextStyle(
                          fontFamily: poppinsRegularFont,
                          color: black4A48,
                          fontSize: 14),
                      decoration: InputDecoration(
                        isDense: true,
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide(color: white, width: 1)),
                        disabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide(color: white, width: 1)),
                        enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide(color: white, width: 1)),
                        focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide(color: white, width: 1)),
                        hintText: "Type to search...",
                        hintStyle: TextStyle(
                            color: greyA2A7,
                            fontSize: 14,
                            fontFamily: poppinsRegularFont),
                        suffixIcon: Container(
                          height: 50,
                          width: 51,
                          decoration: BoxDecoration(
                              color: black4A48,
                              borderRadius: BorderRadius.only(
                                  topRight: Radius.circular(10),
                                  bottomRight: Radius.circular(10))),
                          child:
                          Icon(CupertinoIcons.search, color: white, size: 25),
                        ),
                      )),
                ),
              ),
            ),
            SizedBox(
              height: 20,
            ),
            SizedBox(
              height: 120,
              child: ScrollConfiguration(
                behavior: MyBehavior(),
                child: ListView.builder(
                  padding:
                  EdgeInsets.only(left: 25, right: 10, top: 10, bottom: 10),
                  itemBuilder: (context, index) => Padding(
                    padding: const EdgeInsets.only(right: 15.0),
                    child: InkWell(
                      onTap: homeController.dataList[index]["onTap"],
                      child: Container(
                        height: 120,
                        width: 120,
                        decoration: BoxDecoration(
                            color: white,
                            borderRadius: BorderRadius.circular(8),
                            boxShadow: [
                              BoxShadow(
                                color: black.withOpacity(0.10),
                                blurRadius: 16,
                              )
                            ]),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset(
                              homeController.dataList[index]["image"],
                              height: 55,
                              width: 55,
                            ),
                            SizedBox(
                              height: 5,
                            ),
                            TextWidget.poppinsMediumText(
                                color: black4A48,
                                fontSize: 9,
                                text: homeController.dataList[index]["text"])
                          ],
                        ),
                      ),
                    ),
                  ),
                  itemCount: homeController.dataList.length,
                  shrinkWrap: true,
                  scrollDirection: Axis.horizontal,
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
