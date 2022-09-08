import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lenskart/constants/colors.dart';
import 'package:lenskart/constants/images.dart';
import 'package:lenskart/screen/EyeGlasses/contactlens_screen.dart';
import 'package:lenskart/screen/EyeGlasses/eyeglasses_screen.dart';
import 'package:lenskart/screen/Product/product_listview_screen.dart';
import 'package:lenskart/widgets/commom_widgets.dart';
import 'package:lenskart/widgets/common_button.dart';
import 'package:lenskart/widgets/common_text_widget.dart';



class CommonGridWidget extends StatelessWidget {
  final dynamic list;

  CommonGridWidget({this.list});



  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) => GridView.count(
        padding: EdgeInsets.only(left: 20, right: 20, top: 30, bottom: 25),
        childAspectRatio: MediaQuery.of(context).size.aspectRatio * 3 / 1.5,
        shrinkWrap: true,
        crossAxisCount: 3,
        crossAxisSpacing: 12.5,
        mainAxisSpacing: 13,
        physics: NeverScrollableScrollPhysics(),
        children: List.generate(
          list.length,
          (index) => InkWell(
            onTap: () {
              bottomSheet();
            },
            child: Container(
              decoration: BoxDecoration(
                  color: list[index]["color"],
                  borderRadius: BorderRadius.circular(8)),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    list[index]["image"],
                    height: 35,
                    width: 60,
                  ),
                  SizedBox(
                    height: 9,
                  ),
                  TextWidget.poppinsMediumText(
                      color: black4A48, text: list[index]["text"], fontSize: 9)
                ],
              ),
            ),
          ),
        ).toList(),
      ),
    );
  }


}


class CommonHomeGrid extends StatelessWidget {
  final dynamic list;


  CommonHomeGrid({this.list});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) => GridView.count(
        padding: EdgeInsets.only(left: 20, right: 20, top: 30, bottom: 25),
        childAspectRatio: MediaQuery.of(context).size.aspectRatio * 3 / 1.5,
        shrinkWrap: true,
        crossAxisCount: 3,
        crossAxisSpacing: 12.5,
        mainAxisSpacing: 13,
        physics: NeverScrollableScrollPhysics(),
        children: List.generate(
          list.length,
              (index) => InkWell(
            onTap: () {
              index==2?bottomSheet2():
              bottomSheet();
            },
            child: Container(
              decoration: BoxDecoration(
                  color: list[index]["color"],
                  borderRadius: BorderRadius.circular(8)),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    list[index]["image"],
                    height: 35,
                    width: 60,
                  ),
                  SizedBox(
                    height: 9,
                  ),
                  TextWidget.poppinsMediumText(
                      color: black4A48, text: list[index]["text"], fontSize: 9)
                ],
              ),
            ),
          ),
        ).toList(),
      ),
    );
  }


}


class CommonEyeGlassesGrid extends StatelessWidget {
  final dynamic list;


  CommonEyeGlassesGrid({this.list});

  @override
  Widget build(BuildContext context) {
    return  LayoutBuilder(
      builder: (context, constraints) => GridView.count(
        childAspectRatio:
        MediaQuery.of(context).size.aspectRatio * 3 / 1.7,
        shrinkWrap: true,
        crossAxisCount: 2,
        crossAxisSpacing: 20,
        mainAxisSpacing: 20,
        padding: EdgeInsets.only(left: 25,right: 25,top: 25,bottom: 25),
        physics: NeverScrollableScrollPhysics(),
        children: List.generate(
            list.length,
                (index) => InkWell(
                  onTap: (){
                    Get.to(ProductListViewScreen());
                  },
                  child: Container(
              decoration: BoxDecoration(
                    color: white,
                    borderRadius: BorderRadius.circular(8),
                    boxShadow: [
                      BoxShadow(
                          color: black.withOpacity(0.08),
                          blurRadius: 16
                      )
                    ]
              ),
              child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 15.0,vertical: 25),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(list[index]['image'],height: 42,width: 120,),
                      SizedBox(
                        height: 20,
                      ),
                      TextWidget.poppinsMediumText(
                          color: black4A48,
                          fontSize: 20,
                          text: list[index]['text']
                      ),
                      SizedBox(
                        height: 5,
                      ),
                      TextWidget.poppinsSemiBoldText(
                          text: list[index]['subText'],
                          fontSize: 12,
                          color: appThemeColor
                      )
                    ],
                  ),
              ),
            ),
                )).toList(),
      ),
    );
  }
}

