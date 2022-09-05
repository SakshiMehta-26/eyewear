import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lenskart/constants/images.dart';
import 'package:lenskart/screen/MemberShip/buy_membership_screen.dart';
import 'package:lenskart/widgets/common_appbar.dart';
import 'package:lenskart/widgets/common_button.dart';

class EyeShadeMemberShipScreen extends StatelessWidget {
  const EyeShadeMemberShipScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          ///AppBar view
          CommonAppBar.commonAppBar(text: "Eyeshades Membership"),
          Expanded(
            child: ScrollConfiguration(
              behavior: MyBehavior(),
              child: SingleChildScrollView(
                child: InkWell(
                  onTap: (){
                    Get.to(BuyMemberShipScreen());
                  },
                  child: Image.asset(
                    Images.eyeShadeMembershipImage,
                    width: Get.width,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
