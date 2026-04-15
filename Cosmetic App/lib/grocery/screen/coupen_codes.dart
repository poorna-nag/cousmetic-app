import 'dart:convert';

import 'package:royalmart/grocery/General/AppConstant.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:royalmart/model/Cuponcode.dart';
import 'package:http/http.dart' as http;
import 'package:fluttertoast/fluttertoast.dart';

class CouponCodes extends StatefulWidget {
  const CouponCodes({Key? key}) : super(key: key);

  @override
  State<CouponCodes> createState() => _CouponCodesState();
}

class _CouponCodesState extends State<CouponCodes> {
  bool isLoading = true;
  List<CuponCode> couponCodesList = [];

  @override
  void initState() {
    super.initState();
    init();
  }

  init() async {
    await getCoupans();
    if (mounted) {
      setState(() {
        isLoading = false;
      });
    }
  }

  Future<List<CuponCode>?> getCoupans() async {
    try {
      String link = GroceryAppConstant.base_url +
          "manage/api/coupon_codes/all/?X-Api-Key=" +
          GroceryAppConstant.API_KEY +
          "&shop_id=" +
          GroceryAppConstant.Shop_id +
          "&code=";
      print("coupon-----.${link}");
      final response = await http.get(Uri.parse(link));
      if (response.statusCode == 200) {
        var responseData = json.decode(response.body);

        if (responseData["data"] != null && responseData["data"]["coupon_codes"] != null) {
          List<dynamic> galleryArray = responseData["data"]["coupon_codes"];
          List<CuponCode> list = CuponCode.getListFromJson(galleryArray);
          couponCodesList.addAll(list);
          print("hellllo");
        }
      }
    } catch (e) {
      print("Error fetching coupons: $e");
    }
    return null;
  }

  Widget _buildEmptyState() {
    return Center(
      child: Container(
        margin: EdgeInsets.all(32),
        padding: EdgeInsets.all(32),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: GroceryAppColors.tela.withOpacity(0.08),
              spreadRadius: 5,
              blurRadius: 15,
              offset: Offset(0, 5),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    GroceryAppColors.tela.withOpacity(0.15),
                    const Color.fromARGB(255, 235, 34, 81).withOpacity(0.05),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.local_offer_outlined,
                size: 70,
                color: GroceryAppColors.tela,
              ),
            ),
            SizedBox(height: 28),
            Text(
              "No Coupons Yet!",
              style: TextStyle(
                color: Colors.black87,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 16),
            Text(
              "Check back later for exciting offers and exclusive discounts on your favorite products.",
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.black54,
                fontSize: 15,
                height: 1.5,
              ),
            ),
            SizedBox(height: 32),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: GroceryAppColors.tela,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                padding: EdgeInsets.symmetric(horizontal: 40, vertical: 14),
                elevation: 4,
                shadowColor: GroceryAppColors.tela.withOpacity(0.5),
              ),
              child: Text(
                "Go Back",
                style: TextStyle(
                  fontSize: 16, 
                  fontWeight: FontWeight.bold, 
                  color: Colors.white,
                  letterSpacing: 1.1,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCouponCard(int index) {
    return Container(
      margin: EdgeInsets.only(left: 16, right: 16, top: 12, bottom: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: GroceryAppColors.tela.withOpacity(0.15),
            spreadRadius: 2,
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Row(
          children: [
            // Left gradient section
            Container(
              width: 110,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    const Color.fromARGB(255, 236, 16, 104),
                    const Color.fromARGB(255, 224, 12, 108),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 24.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(Icons.discount_rounded, color: Colors.white, size: 28),
                    ),
                    SizedBox(height: 12),
                    Text(
                      "OFFER",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w900,
                        fontSize: 16,
                        letterSpacing: 2.0,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // Right info section
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            couponCodesList[index].code ?? "",
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                              letterSpacing: 1.2,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        Material(
                          color: Colors.transparent,
                          child: InkWell(
                            borderRadius: BorderRadius.circular(8),
                            onTap: () {
                              Clipboard.setData(ClipboardData(
                                  text: couponCodesList[index].code.toString()));
                              Fluttertoast.showToast(msg: "Coupon code copied successfully!");
                            },
                            child: Container(
                              padding: EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: GroceryAppColors.tela.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(
                                  color: GroceryAppColors.tela.withOpacity(0.3),
                                ),
                              ),
                              child: Icon(
                                Icons.copy_rounded,
                                size: 18,
                                color: GroceryAppColors.tela,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 12),
                    Divider(color: Colors.grey.withOpacity(0.3), height: 1),
                    SizedBox(height: 12),
                    _buildInfoRow(Icons.arrow_downward_rounded, "Max Discount",
                        "\u{20B9}${couponCodesList[index].maxVal}"),
                    SizedBox(height: 6),
                    _buildInfoRow(Icons.shopping_bag_outlined, "Min Order",
                        "\u{20B9}${couponCodesList[index].minVal}"),
                    SizedBox(height: 6),
                    _buildInfoRow(Icons.event_available_outlined, "Valid Until",
                        "${couponCodesList[index].xdate}"),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Row(
      children: [
        Icon(icon, size: 16, color: Colors.grey.shade600),
        SizedBox(width: 6),
        Text(
          "$label: ",
          style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
        ),
        Expanded(
          child: Text(
            value,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.bold,
              color: GroceryAppColors.tela,
            ),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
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
      body: isLoading
          ? Center(
              child: CircularProgressIndicator(
                color: GroceryAppColors.tela,
              ),
            )
          : couponCodesList.isEmpty
              ? _buildEmptyState()
              : ListView.builder(
                  padding: EdgeInsets.symmetric(vertical: 16),
                  physics: BouncingScrollPhysics(),
                  itemCount: couponCodesList.length,
                  itemBuilder: (BuildContext context, int index) {
                    return _buildCouponCard(index);
                  },
                ),
    );
  }
}
