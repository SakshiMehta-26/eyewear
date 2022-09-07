import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lenskart/constants/colors.dart';
import 'package:lenskart/screen/Cart/add_address_screen.dart';
import 'package:lenskart/screen/Cart/make_payment_screen.dart';
import 'package:lenskart/widgets/commom_widgets.dart';
import 'package:lenskart/widgets/common_appbar.dart';
import 'package:lenskart/widgets/common_text_widget.dart';

class SelectAddressScreen extends StatelessWidget {
  const SelectAddressScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: white,
      body: Stack(
        children: [
          Column(
            children: [
              ///appBar view
              CommonAppBar.commonAppBar(text: "My Address"),
              Expanded(
                child: Column(
                  children: [
                    SizedBox(
                      height: 15,
                    ),
                    ///Add new address view
                    addNewAddressView(),
                    SizedBox(
                      height: 15,
                    ),
                    ///address view
                    addressView()
                  ],
                ),
              )
            ],
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: bottomView(text: "Continue", onTap: () {
              Get.to(MakePaymentScreen());
            }),
          )
        ],
      ),
    );
  }

  Widget addNewAddressView() {
    return Container(
      decoration: BoxDecoration(color: white, boxShadow: [
        BoxShadow(
          color: black1010.withOpacity(0.08),
          blurRadius: 16,
        )
      ]),
      padding: EdgeInsets.symmetric(horizontal: 25, vertical: 25),
      child: InkWell(
        onTap: (){
          Get.to(AddAddressScreen());
        },
        child: Row(
          children: [
            Icon(
              Icons.add,
              color: appThemeColor,
              size: 25,
            ),
            SizedBox(
              width: 12,
            ),
            TextWidget.poppinsMediumText(
                text: "ADD A NEW ADDRESS", color: appThemeColor, fontSize: 16)
          ],
        ),
      ),
    );
  }

  Widget addressView() {
    return Container(
      decoration: BoxDecoration(color: white, boxShadow: [
        BoxShadow(
          color: black1010.withOpacity(0.08),
          blurRadius: 16,
        )
      ]),
      padding: EdgeInsets.symmetric(horizontal: 52, vertical: 20),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 20.0),
            child: Container(
              height: 24,
              width: 24,
              decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(color: appThemeColor, width: 1.5),
                  shape: BoxShape.circle),
              alignment: Alignment.center,
              child: Container(
                height: 13,
                width: 13,
                decoration:
                    BoxDecoration(color: appThemeColor, shape: BoxShape.circle),
              ),
            ),
          ),
          SizedBox(
            width: 40,
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextWidget.poppinsMediumText(
                    text: "Jack Aranda", color: black4A48, fontSize: 16),
                SizedBox(
                  height: 10,
                ),
                TextWidget.poppinsMediumText(
                    text:
                        "Mob. 1234567890 603, idea2code, 6th Flore Subh Sqwer, Near Kabir mandir B.R.T.S Station, Lal Darvaja, Surat - 395008 Gujarat, IN",
                    color: black4A48,
                    fontSize: 16),
                SizedBox(
                  height: 25,
                ),
                Row(
                  children: [
                    Expanded(
                      child: MaterialButton(
                        onPressed: () {
                          Get.to(AddAddressScreen());
                        },
                        height: 40,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                            side: BorderSide(color: appThemeColor, width: 1)),
                        child: TextWidget.poppinsMediumText(
                            fontSize: 14, color: appThemeColor, text: "Edit"),
                      ),
                    ),
                    SizedBox(
                      width: 19,
                    ),
                    Expanded(
                      child: MaterialButton(
                        onPressed: () {},
                        color: appThemeColor,
                        height: 40,
                        child: TextWidget.poppinsMediumText(
                            color: white, fontSize: 14, text: "Delete"),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10)),
                      ),
                    )
                  ],
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}
