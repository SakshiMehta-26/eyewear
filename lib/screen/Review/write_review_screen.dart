import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:get/get.dart';
import 'package:lenskart/constants/colors.dart';
import 'package:lenskart/constants/images.dart';
import 'package:lenskart/widgets/common_appbar.dart';
import 'package:lenskart/widgets/common_button.dart';
import 'package:lenskart/widgets/common_text_widget.dart';
import 'package:lenskart/widgets/common_textfield.dart';

class WriteReviewScreen extends StatelessWidget {
  final TextEditingController titleController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    print("Height::::${Get.height}");
    return Scaffold(
      backgroundColor: white,
      body: Column(
        children: [
          CommonAppBar.commonAppBar(text: "Write A Review"),
          SizedBox(
            height: 20,
          ),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  ///top view
                  topView(),

                  ///center view
                  centerView(),

                  ///bottom View
                  bottomView()
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget topView() {
    return Column(
      children: [
        Container(
          decoration: BoxDecoration(color: white, boxShadow: [
            BoxShadow(color: black1010.withOpacity(0.08), blurRadius: 16)
          ]),
          padding: EdgeInsets.symmetric(horizontal: 30, vertical: 30),
          child: Row(
            children: [
              Image.asset(
                Images.recommendedListImage5,
                height: 39,
                width: 120,
              ),
              Spacer(),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextWidget.poppinsSemiBoldText(
                      color: black4A48, text: "Eyeshades Blu", fontSize: 16),
                  SizedBox(
                    height: 5,
                  ),
                  Row(
                    children: [
                      TextWidget.poppinsSemiBoldText(
                          text: "₹ 3000 ", fontSize: 16, color: black4A48),
                      TextWidget.poppinsSemiBoldText(
                          color: white9F9F, fontSize: 12, text: "₹ 3665 "),
                      TextWidget.poppinsSemiBoldText(
                          text: "70%off", fontSize: 16, color: appThemeColor)
                    ],
                  )
                ],
              )
            ],
          ),
        ),
        SizedBox(
          height: 30,
        ),
        RatingBar(
          initialRating: 4,
          minRating: 1,
          direction: Axis.horizontal,
          allowHalfRating: true,
          itemCount: 5,
          itemPadding: EdgeInsets.symmetric(horizontal: 4.0),
          ratingWidget: RatingWidget(
            full: Icon(
              Icons.star,
              color: appThemeColor,
            ),
            half: Icon(
              Icons.star,
              color: appThemeColor,
            ),
            empty: Icon(Icons.star_border, color: appThemeColor),
          ),
          onRatingUpdate: (rating) {
            print(rating);
          },
        )
      ],
    );
  }

  Widget centerView() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 25.0),
      child: Column(
        children: [
          SizedBox(
            height: 30,
          ),
          CommonTextField(
            hintText: "Title",
            controller: titleController,
          ),
          SizedBox(
            height: 15,
          ),
          CommonTextField(
            hintText: "Description",
            controller: descriptionController,
            maxLine: 4,
            textLength: 1000,
          ),
          SizedBox(
            height: 15,
          ),
          CommonTextField(
            hintText: "Name",
            controller: nameController,
          ),
          SizedBox(
            height: 15,
          ),
          CommonTextField(
            hintText: "Email",
            controller: emailController,
          ),
        ],
      ),
    );
  }

  Widget bottomView() {
    return Padding(
      padding: EdgeInsets.only(left: 25,right: 30,top: 40,bottom: 50),
      child: CommonButton(
        onTap: () {},
        text: "Submit",
      ),
    );
  }
}
