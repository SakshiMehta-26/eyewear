import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lenskart/constants/colors.dart';
import 'package:lenskart/constants/images.dart';
import 'package:lenskart/screen/Home/HomerView/nearby_store_view.dart';
import 'package:lenskart/widgets/commom_widgets.dart';
import 'package:lenskart/widgets/common_appbar.dart';
import 'package:lenskart/widgets/common_button.dart';
import 'package:lenskart/widgets/common_text_widget.dart';

class ContactLensScreen extends StatelessWidget {
  const ContactLensScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: white,
      body: Column(
        children: [
          ///Appbar view
          CommonAppBar.commonAppBar(text: "Contact Lens"),
          Expanded(
            child: ScrollConfiguration(
              behavior: MyBehavior(),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    ///banner view
                    bannerView(),
                    ///disposability view
                    disposabilityView(),
                    ///Brands view
                    brandView(),
                    ///banner view
                    banner2View(),
                    ///power view
                    powerView(),
                    ///lens solution view
                    lensSolutionView(),
                    ///near by store view
                    NearByStoreView()
                  ],
                ),
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget bannerView(){
    return Image.asset(
        Images.contactLensBanner,
      height: 212,
      width: Get.width,
      fit: BoxFit.cover,
    );
  }

  Widget disposabilityView(){
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 25.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 20,
          ),
          TextWidget.poppinsMediumText(
            text: "Disposability",
            fontSize: 20,
            color: black4A48
          ),
          SizedBox(
            height: 20,
          ),
         commonContactLentRow(text: "Monthly - 8 hrs usage",text2: "Yearly"),
          SizedBox(
            height: 15,
          ),
          commonContactLentRow2(
            text: "Daily",
            text2: "Monthly - 24 hrs usage"
          ),
          SizedBox(
            height: 15,
          ),
          commonContactLentRow(text: "Lens Solution",text2: "Color"),
        ],
      ),
    );
  }

  Widget brandView(){
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 25.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 20,
          ),
          TextWidget.poppinsMediumText(
              text: "Brands",
              fontSize: 20,
              color: black4A48
          ),
          SizedBox(
            height: 20,
          ),
          commonContactLentRow(text: "Johnson & Johnson",text2: "Alcon"),
          SizedBox(
            height: 15,
          ),
          commonContactLentRow2(
              text: "Aqualens",
              text2: "Bausch Lomb"
          ),
          SizedBox(
            height: 15,
          ),
          commonContactLentRow(text: "Soflens",text2: "Acuvue"),
          SizedBox(
            height: 15,
          ),
          commonContactLentRow2(
              text: "Air Optix",
              text2: "Iconnect"
          ),
          SizedBox(
            height: 15,
          ),
          Container(
            height: 50,
            alignment: Alignment.center,
            decoration: BoxDecoration(
                border: Border.all(color: black4A48,width: 1),
                borderRadius: BorderRadius.circular(5)
            ),
            child: TextWidget.poppinsMediumText(
                text: "Pure Vision",
                color: black4A48,
                fontSize: 14
            ),
          ),
          SizedBox(
            height: 25,
          )
        ],
      ),
    );
  }

  Widget banner2View(){
    return Image.asset(
      Images.contactLensBannerImage2,
      height: 187,
      width: Get.width,
      fit: BoxFit.cover,
    );
  }

  Widget powerView(){
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 25.0,vertical: 25),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
           TextWidget.poppinsMediumText(
             text: "Power",
             color: black4A48,
             fontSize: 20
           ),
          SizedBox(
            height: 20,
          ),
          Row(
            children: [
              commonPowerContainer(text: "[-] SPH Power",subText: "(CYL < 0.5)"),
              SizedBox(
                width: 20,
              ),
              commonPowerContainer(text: "[+] SPH Power",subText: "(CYL < 0.5)"),
            ],
          ),
          SizedBox(
            height: 20,
          ),
          Row(
            children: [
              commonPowerContainer(text: "Toric Power",subText: "(CYL > 0.75)"),
              SizedBox(
                width: 20,
              ),
              commonPowerContainer(text: "High SPH Power",subText: "(SPH > 9)"),
            ],
          )
        ],
      ),
    );
  }

  Widget lensSolutionView(){
    return Padding(
      padding: const EdgeInsets.only(left: 25.0,right: 25.0,bottom: 25),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextWidget.poppinsMediumText(
              text: "Lens Solution",
              color: black4A48,
              fontSize: 20
          ),
          SizedBox(
            height: 20,
          ),
          commonLensSolutionContainer(
            text: "Aqualens\nLens Solution",
            image: Images.lensSolutionImage1
          ),
          SizedBox(
            height: 15,
          ),
          commonLensSolutionContainer(
              text: "Opti-Free\nLens Solution",
              image: Images.lensSolutionImage2
          ),
        ],
      ),
    );
  }

}
