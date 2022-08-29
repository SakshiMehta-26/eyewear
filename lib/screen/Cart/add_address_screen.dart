import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:lenskart/constants/colors.dart';
import 'package:lenskart/constants/images.dart';
import 'package:lenskart/screen/Cart/make_payment_screen.dart';
import 'package:lenskart/widgets/commom_widgets.dart';
import 'package:lenskart/widgets/common_appbar.dart';
import 'package:lenskart/widgets/common_button.dart';
import 'package:lenskart/widgets/common_text_widget.dart';
import 'package:lenskart/widgets/common_textfield.dart';

class AddAddressScreen extends StatelessWidget {
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController nameController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: white,
      body: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          Column(
            children: [
              ///appBarView
              CommonAppBar.commonAppBar(text: "Add Address"),
              Expanded(
                child: ScrollConfiguration(
                  behavior: MyBehavior(),
                  child: SingleChildScrollView(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 25.0,vertical: 15),
                      child: Column(
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(top: 15.0),
                                child: SvgPicture.asset(Images.call),
                              ),
                              SizedBox(
                                width: 15,
                              ),
                              Expanded(
                                child: Column(
                                  children: [
                                    TextFormField(
                                      cursorColor: black4A48,
                                      style: TextStyle(
                                          fontFamily: poppinsSemiBoldFont, color: black4A48, fontSize: 14),
                                      controller: phoneController,
                                      keyboardType: TextInputType.phone,
                                      decoration: InputDecoration(
                                        prefixIcon: Padding(
                                          padding: const EdgeInsets.only(left: 15, right: 15),
                                          child: Row(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              TextWidget.poppinsMediumText(
                                                  color: black4A48, text: "+91", fontSize: 16),
                                              SizedBox(
                                                width: 10,
                                              ),
                                              Container(
                                                height: 30,
                                                width: 2,
                                                color: greyEBEB,
                                              )
                                            ],
                                          ),
                                        ),
                                        border: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(5),
                                            borderSide: BorderSide(color: whiteD9D9,width: 1)
                                        ),
                                        focusedBorder: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(5),
                                            borderSide: BorderSide(color: whiteD9D9,width: 1)
                                        ),
                                        enabledBorder: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(5),
                                            borderSide: BorderSide(color: whiteD9D9,width: 1)
                                        ),
                                        hintText:"Enter Your Phone",
                                        hintStyle: TextStyle(
                                            color: greyA2A7,
                                            fontSize: 14,
                                            fontFamily: poppinsMediumFont
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      height: 15,
                                    ),
                                    CommonTextField(hintText: "Enter Your Email", controller: phoneController),
                                  ],
                                ),
                              )
                            ],
                          ),
                          SizedBox(
                            height: 15,
                          ),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(top: 15.0),
                                child: SvgPicture.asset(Images.userIcon),
                              ),
                              SizedBox(
                                width: 15,
                              ),
                              Expanded(
                                child: Column(
                                  children: [
                                    CommonTextField(hintText: "First Name & Last Name", controller: phoneController),
                                    SizedBox(
                                      height: 15,
                                    ),
                                    CommonTextField(hintText: "Country", controller: phoneController),
                                  ],
                                ),
                              )
                            ],
                          ),
                          SizedBox(
                            height: 15,
                          ),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(top: 15.0),
                                child: SvgPicture.asset(Images.mapTrifold),
                              ),
                              SizedBox(
                                width: 15,
                              ),
                              Expanded(
                                child: Column(
                                  children: [
                                    CommonTextField(hintText: "Zip Code", controller: phoneController),
                                    SizedBox(
                                      height: 15,
                                    ),
                                    CommonTextField(hintText: "Address", controller: phoneController),
                                    SizedBox(
                                      height: 15,
                                    ),
                                    CommonTextField(hintText: "Locality", controller: phoneController),
                                    SizedBox(
                                      height: 15,
                                    ),
                                    CommonTextField(hintText: "City/District", controller: phoneController),
                                    SizedBox(
                                      height: 15,
                                    ),
                                    CommonTextField(hintText: "State", controller: phoneController),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          SizedBox(
                            height: 120,
                          )
                        ],
                      ),
                    ),
                  ),
                ),
              )
            ],
          ),
          ///bottom view
          bottomView(text: "Save",onTap: (){
            Get.to(MakePaymentScreen());
          })
        ],
      ),
    );
  }
}
