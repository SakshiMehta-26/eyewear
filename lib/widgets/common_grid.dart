import 'package:flutter/material.dart';
import 'package:lenskart/constants/colors.dart';
import 'package:lenskart/widgets/common_text_widget.dart';

class CommonGridWidget extends StatelessWidget {
    final dynamic list;


    CommonGridWidget({ this.list});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) => GridView.count(
        padding:
        EdgeInsets.only(left: 20, right: 20, top: 30, bottom: 25),
        childAspectRatio:
        MediaQuery.of(context).size.aspectRatio * 3 / 1.5,
        shrinkWrap: true,
        crossAxisCount: 3,
        crossAxisSpacing: 12.5,
        mainAxisSpacing: 13,
        physics: NeverScrollableScrollPhysics(),
        children: List.generate(
          list.length,
              (index) => Container(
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
                    color: black4A48,
                    text: list[index]["text"],
                    fontSize: 9)
              ],
            ),
          ),
        ).toList(),
      ),
    );
  }
}
