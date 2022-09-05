import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lenskart/constants/colors.dart';
import 'package:lenskart/controller/search_controller.dart';
import 'package:lenskart/screen/Search/SearchView/best_seller_view.dart';
import 'package:lenskart/screen/Search/SearchView/new_arrival_view.dart';
import 'package:lenskart/screen/Search/SearchView/recent_view.dart';
import 'package:lenskart/screen/Search/SearchView/shop_our_collection_view.dart';
import 'package:lenskart/screen/Search/SearchView/top_search_view.dart';
import 'package:lenskart/widgets/commom_widgets.dart';
import 'package:lenskart/widgets/common_appbar.dart';
import 'package:lenskart/widgets/common_button.dart';
import 'package:lenskart/widgets/common_text_widget.dart';

class SearchScreen extends StatelessWidget {
  final SearchController searchController = Get.put(SearchController());
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey();


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: scaffoldKey,
      backgroundColor: white,
      drawer: commonDrawer(
          onTap:(){
            Navigator.pop(context);
          }
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ///AppBar
          CommonAppBar.commonHomeAppbar(onTap: (){
            scaffoldKey.currentState!.openDrawer();
          }),
          SizedBox(
            height: 10,
          ),
          Expanded(
            child: ScrollConfiguration(
              behavior: MyBehavior(),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 20),
                      child: Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 25),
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
                                  cursorColor: black4A48,
                                  style: TextStyle(
                                      fontFamily: poppinsRegularFont,
                                      color: black4A48,
                                      fontSize: 14),
                                  decoration: InputDecoration(
                                    isDense: true,
                                    border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(10),
                                        borderSide:
                                            BorderSide(color: white, width: 1)),
                                    enabledBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(10),
                                        borderSide:
                                            BorderSide(color: white, width: 1)),
                                    focusedBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(10),
                                        borderSide:
                                            BorderSide(color: white, width: 1)),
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
                                              bottomRight:
                                                  Radius.circular(10))),
                                      child: Icon(CupertinoIcons.search,
                                          color: white, size: 25),
                                    ),
                                  )),
                            ),
                          ),
                        ],
                      ),
                    ),
                    ///Top Search View
                    TopSearchView(),
                    ///Recently viewed
                    RecentlyView(),
                    ///Best Seller View
                    BestSellerView(),
                    ///New Arrival View
                    NewArrivalView(),
                    ///Shop Our Collection View
                    ShopOreCollectionView()
                  ],
                ),
              ),
            ),
          ),

        ],
      ),
    );
  }
}
