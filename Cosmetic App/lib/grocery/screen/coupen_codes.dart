import 'dart:convert';

import 'package:royalmart/grocery/General/AppConstant.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:royalmart/model/Cuponcode.dart';
import 'package:http/http.dart' as http;

class CouponCodes extends StatefulWidget {
  const CouponCodes({Key? key}) : super(key: key);

  @override
  State<CouponCodes> createState() => _CouponCodesState();
}

class _CouponCodesState extends State<CouponCodes> {
  bool isLoading = true;
  CuponCode couponCodes = CuponCode();
  List<CuponCode> couponCodesList = [];
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    init();
  }

  init() async {
    await getCoupans();
    setState(() {
      isLoading = false;
    });
  }

  Future<List<CuponCode>?> getCoupans() async {
    String link = GroceryAppConstant.base_url +
        "manage/api/coupon_codes/all/?X-Api-Key=" +
        GroceryAppConstant.API_KEY +
        "&shop_id=" +
        GroceryAppConstant.Shop_id +
        "&code=";
//      GroceryAppConstant.base_url + "manage/api/coupon_codes/all/?X-Api-Key=" +
//      GroceryAppConstant.API_KEY + "shop_id=" + GroceryAppConstant.Shop_id +"code="+code;
    print("coupon-----.${link}");
    final response = await http.get(Uri.parse(link));
    if (response.statusCode == 200) {
      var responseData = json.decode(response.body);

      List<dynamic> galleryArray = responseData["data"]["coupon_codes"];
      List<CuponCode> list = CuponCode.getListFromJson(galleryArray);
      couponCodesList.addAll(list);
      print("hellllo");
    }
//    print("List Size: ${list.length}");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          elevation: 0,
          flexibleSpace: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  GroceryAppColors.tela,
                  GroceryAppColors.telamoredeep,
                ],
              ),
            ),
          ),
          leading: Container(
            margin: EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: IconButton(
              onPressed: () {
                Navigator.pop(context);
              },
              icon: Icon(
                Icons.arrow_back_ios_new_rounded,
                color: Colors.white,
                size: 20,
              ),
            ),
          ),
          title: Row(
            children: [
              Container(
                padding: EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  Icons.local_offer_rounded,
                  color: Colors.white,
                  size: 20,
                ),
              ),
              SizedBox(width: 12),
              Text(
                "Coupon Codes",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 0.5,
                ),
              ),
            ],
          ),
        ),
        backgroundColor: GroceryAppColors.tela.withOpacity(0.05),
        body: isLoading
            ? (Container(
                child: Center(
                  child: CircularProgressIndicator(
                    strokeWidth: 3.0,
                    valueColor:
                        AlwaysStoppedAnimation<Color>(GroceryAppColors.tela),
                  ),
                ),
              ))
            : Container(
                padding: EdgeInsets.all(16),
                child: ListView.builder(
                    itemCount:
                        couponCodesList.isEmpty ? 0 : couponCodesList.length,
                    itemBuilder: (BuildContext context, int index) {
                      return Container(
                        margin: EdgeInsets.only(bottom: 16),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [
                              Colors.white,
                              GroceryAppColors.tela.withOpacity(0.05),
                            ],
                          ),
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: GroceryAppColors.tela.withOpacity(0.15),
                              blurRadius: 12,
                              offset: Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Stack(
                          children: [
                            Padding(
                              padding: EdgeInsets.all(16),
                              child: Row(
                                children: [
                                  // Logo Container
                                  Container(
                                    height: 90,
                                    width: 90,
                                    decoration: BoxDecoration(
                                      gradient: LinearGradient(
                                        colors: [
                                          GroceryAppColors.tela
                                              .withOpacity(0.1),
                                          GroceryAppColors.telamoredeep
                                              .withOpacity(0.1),
                                        ],
                                      ),
                                      borderRadius: BorderRadius.circular(16),
                                      border: Border.all(
                                        color: GroceryAppColors.tela
                                            .withOpacity(0.3),
                                        width: 2,
                                      ),
                                    ),
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(14),
                                      child: Image.asset(
                                        "assets/images/logo.png",
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 16),
                                  // Details Column
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        // Coupon Code
                                        Row(
                                          children: [
                                            Icon(
                                              Icons.confirmation_number_rounded,
                                              size: 16,
                                              color:
                                                  GroceryAppColors.telamoredeep,
                                            ),
                                            SizedBox(width: 6),
                                            Text(
                                              "Code: ",
                                              style: TextStyle(
                                                fontSize: 13,
                                                color: Colors.grey[600],
                                              ),
                                            ),
                                            Flexible(
                                              child: Text(
                                                couponCodesList[index].code ??
                                                    "",
                                                style: TextStyle(
                                                  color: GroceryAppColors.tela,
                                                  fontWeight: FontWeight.bold,
                                                  fontSize: 14,
                                                ),
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                            ),
                                          ],
                                        ),
                                        SizedBox(height: 8),
                                        // Max Discount
                                        Row(
                                          children: [
                                            Icon(
                                              Icons.discount_rounded,
                                              size: 16,
                                              color:
                                                  GroceryAppColors.telamoredeep,
                                            ),
                                            SizedBox(width: 6),
                                            Text(
                                              "Max Discount: ",
                                              style: TextStyle(
                                                fontSize: 13,
                                                color: Colors.grey[600],
                                              ),
                                            ),
                                            Text(
                                              "\u{20B9}${couponCodesList[index].maxVal}",
                                              style: TextStyle(
                                                color: GroceryAppColors.tela,
                                                fontWeight: FontWeight.bold,
                                                fontSize: 14,
                                              ),
                                            ),
                                          ],
                                        ),
                                        SizedBox(height: 8),
                                        // Min Order
                                        Row(
                                          children: [
                                            Icon(
                                              Icons.shopping_cart_rounded,
                                              size: 16,
                                              color:
                                                  GroceryAppColors.telamoredeep,
                                            ),
                                            SizedBox(width: 6),
                                            Text(
                                              "Min Order: ",
                                              style: TextStyle(
                                                fontSize: 13,
                                                color: Colors.grey[600],
                                              ),
                                            ),
                                            Text(
                                              "\u{20B9}${couponCodesList[index].minVal}",
                                              style: TextStyle(
                                                color: GroceryAppColors.tela,
                                                fontWeight: FontWeight.bold,
                                                fontSize: 14,
                                              ),
                                            ),
                                          ],
                                        ),
                                        SizedBox(height: 8),
                                        // Expiry Date
                                        Row(
                                          children: [
                                            Icon(
                                              Icons.calendar_today_rounded,
                                              size: 16,
                                              color:
                                                  GroceryAppColors.telamoredeep,
                                            ),
                                            SizedBox(width: 6),
                                            Text(
                                              "Expiry: ",
                                              style: TextStyle(
                                                fontSize: 13,
                                                color: Colors.grey[600],
                                              ),
                                            ),
                                            Text(
                                              "${couponCodesList[index].xdate}",
                                              style: TextStyle(
                                                color: GroceryAppColors.tela,
                                                fontWeight: FontWeight.bold,
                                                fontSize: 14,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                  SizedBox(width: 8),
                                ],
                              ),
                            ),
                            // Copy Button
                            Positioned(
                              bottom: 12,
                              right: 12,
                              child: Container(
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [
                                      GroceryAppColors.tela,
                                      GroceryAppColors.telamoredeep,
                                    ],
                                  ),
                                  borderRadius: BorderRadius.circular(12),
                                  boxShadow: [
                                    BoxShadow(
                                      color: GroceryAppColors.tela
                                          .withOpacity(0.3),
                                      blurRadius: 8,
                                      offset: Offset(0, 2),
                                    ),
                                  ],
                                ),
                                child: Material(
                                  color: Colors.transparent,
                                  child: InkWell(
                                    onTap: () {
                                      Clipboard.setData(ClipboardData(
                                          text: couponCodesList[index].code ??
                                              ""));
                                      showLongToast(
                                          "Coupon code copied successfully...");
                                    },
                                    borderRadius: BorderRadius.circular(12),
                                    child: Padding(
                                      padding: EdgeInsets.all(10),
                                      child: Icon(
                                        Icons.copy_rounded,
                                        size: 20,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    }),
              ));
  }
}
