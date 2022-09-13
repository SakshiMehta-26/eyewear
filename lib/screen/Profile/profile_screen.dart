import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:lenskart/constants/colors.dart';
import 'package:lenskart/constants/images.dart';
import 'package:lenskart/screen/AboutUs/about_us_screen.dart';
import 'package:lenskart/screen/MyWallet/my_wallet_screen.dart';
import 'package:lenskart/screen/Notification/manage_notification_screen.dart';
import 'package:lenskart/screen/SavedPower/saved_power_screen.dart';
import 'package:lenskart/screen/WishList/my_wishlist_screen.dart';
import 'package:lenskart/screen/order/myorder_screen.dart';
import 'package:lenskart/widgets/common_button.dart';
import 'package:lenskart/widgets/common_text_widget.dart';
import 'package:lenskart/screen/Cart/select_address_screen.dart';

class ProfileScreen extends StatelessWidget {
  final List<Map> profileList = [
    {"image": Images.myOrder, "text": "My Orders","onTap":(){
      Get.to(MyOrderScreen());
    }},
    {"image": Images.locationIcon, "text": "My Address","onTap":(){
      Get.to(SelectAddressScreen());
    }},
    {"image": Images.wishlistIcon, "text": "My Wishlist","onTap":(){
      Get.to(WishListScreen());
    }},
    {"image": Images.wallet, "text": "My Wallet","onTap":(){
      Get.to(MyWalletScreen());
    }},
    {"image": Images.eyeglasses, "text": "Saved Power","onTap":(){
      Get.to(SavedPowerScreen());
    }},
    {"image": Images.bell, "text": "Manage Notification","onTap":(){
      Get.to(ManageNotificationScreen());
    }},
    {"image": Images.aboutUsIcon, "text": "About Us","onTap":(){
      Get.to(AboutUsScreen());
    }},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: white,
      appBar: AppBar(
        backgroundColor: white,
        elevation: 0,
        leading: InkWell(
          onTap: (){
            Get.back();
          },
            child: Icon(Icons.close, color: black4A48)
        ),
      ),
      body: ScrollConfiguration(
        behavior: MyBehavior(),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Center(
                child: Stack(
                  children: [
                    CircleAvatar(
                      radius: 45,
                      backgroundImage: AssetImage(Images.profileScreenImage),
                    ),
                    Positioned(
                        bottom: 10,
                        right: 0,
                        child: SvgPicture.asset(Images.editProfileIcon))
                  ],
                ),
              ),
              SizedBox(
                height: 15,
              ),
              TextWidget.poppinsSemiBoldText(
                color: black4A48,
                fontSize: 18,
                text: "Jack Aranda"
              ),
              TextWidget.poppinsRegularText(
                text: "+91 12345 67890",
                fontSize: 14,
                color: black4A48
              ),
              SizedBox(
                height: 32,
              ),
              ListView.builder(
                itemCount: profileList.length,
                padding: EdgeInsets.symmetric(horizontal: 25),
                physics: NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemBuilder: (context, index) => Padding(
                  padding: const EdgeInsets.only(bottom: 35.0),
                  child: InkWell(
                    onTap: profileList[index]["onTap"],
                    child: Row(
                      children: [
                        SvgPicture.asset(profileList[index]["image"],height: 25,width: 25,),
                        SizedBox(
                          width: 20,
                        ),
                        TextWidget.poppinsMediumText(
                          color: black4A48,
                          text: profileList[index]["text"],
                          fontSize: 16
                        )
                      ],
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25.0),
                child: Divider(
                  color: greyC3C3,
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 12.0,bottom: 22),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SvgPicture.asset(Images.signOut),
                    SizedBox(width: 15,),
                    TextWidget.poppinsMediumText(
                      color: pinkE012,
                      fontSize: 16,
                      text: "Log out"
                    )
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
