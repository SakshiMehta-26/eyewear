import 'package:flutter/material.dart';
import 'package:lenskart/constants/colors.dart';
import 'package:lenskart/widgets/commom_widgets.dart';
import 'package:lenskart/widgets/common_appbar.dart';
import 'package:lenskart/widgets/common_text_widget.dart';

class SpecificationScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: white,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CommonAppBar.commonAppBar(text: "Specifications"),
          Expanded(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      height: 25,
                    ),
                    TextWidget.poppinsSemiBoldText(
                      text: "General",
                      color: black4A48,
                      fontSize: 16,
                    ),
                    SizedBox(
                      height: 20,
                    ),
                    Table(
                        columnWidths: {
                          0: FractionColumnWidth(.50),
                        },
                        children: [
                          commonSpecificationRow('Model No.', 'LB E14058'),
                          commonSpecificationRow('Frame Size', 'Wide'),
                          commonSpecificationRow('Frame Width', '139 mm'),
                          commonSpecificationRow('Frame Dimensions', '50-20-145'),
                          commonSpecificationRow('Frame colour', 'Sky Blue Transparent'),
                          commonSpecificationRow('Weight', '20 gm'),
                          commonSpecificationRow('Weight Group', 'Light'),
                          commonSpecificationRow('Material', 'TR90 (Flexible Light-Weight)'),
                          commonSpecificationRow('Frame Material', 'TR90'),
                          commonSpecificationRow('Temple Material', 'TR90'),
                          commonSpecificationRow('Frame Style', 'Standard'),
                          commonSpecificationRow('Frame Style Secondary', 'Standard'),
                          commonSpecificationRow('Product Warranty', '1 Year Manufacturer Warranty'),
                          commonSpecificationRow('Gender', 'Unisex'),
                          commonSpecificationRow('Height', '43 mm'),
                          commonSpecificationRow('Condition', 'New'),
                          commonSpecificationRow('Temple Colour', 'Sky Blue Transparent'),
                        ]),
                    SizedBox(
                      height: 10,
                    ),
                    TextWidget.poppinsSemiBoldText(
                      text: "Technical",
                      color: black4A48,
                      fontSize: 16,
                    ),
                    SizedBox(
                      height: 20,
                    ),
                    Table(
                        columnWidths: {
                          0: FractionColumnWidth(.50),
                        },
                        children: [
                          commonSpecificationRow('Brand Name', 'Lenskart Blu'),
                          commonSpecificationRow('Product Type', 'Eyeglasses'),
                          commonSpecificationRow('Frame Type', 'Full Rim'),
                          commonSpecificationRow('Frame Shape', 'Wayfarer'),
                        ]),
                    SizedBox(
                      height: 20,
                    ),
                  ],
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
