import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:royalmart/Auth/signin.dart';
import 'package:royalmart/grocery/BottomNavigation/wishlist.dart';
import 'package:royalmart/grocery/General/AppConstant.dart';
import 'package:royalmart/grocery/dbhelper/CarrtDbhelper.dart';
import 'package:royalmart/grocery/dbhelper/database_helper.dart';
import 'package:royalmart/grocery/model/productmodel.dart';
import 'package:flutter_pagewise/flutter_pagewise.dart';

import 'package:royalmart/grocery/screen/SearchScreen.dart';
import 'package:royalmart/grocery/screen/detailpage.dart';
import 'package:royalmart/constent/app_constent.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Screen2 extends StatefulWidget {
  final String title;
  final String id;
  const Screen2(this.id, this.title) : super();
  @override
  _ScreenState createState() => _ScreenState();
}

class _ScreenState extends State<Screen2> {
  // List<Categary> mvCategary = List();
  List<Products> products1 = [];

  @override
  void initState() {
    checkmvid();
    gatinfoCount();
    super.initState();
  }

  static const int PAGE_SIZE = 15;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: GroceryAppColors.tela.withOpacity(0.05),
      appBar: AppBar(
        elevation: 0,
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                const Color.fromARGB(255, 214, 100, 149),
                                    const Color.fromARGB(255, 234, 110, 155)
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
          child: InkWell(
            onTap: () {
              if (Navigator.canPop(context)) {
                Navigator.pop(context);
              } else {
                SystemNavigator.pop();
              }
            },
            child: Icon(
              Icons.arrow_back_ios_new,
              color: Colors.white,
              size: 20,
            ),
          ),
        ),
        actions: <Widget>[
          Container(
            margin: EdgeInsets.symmetric(horizontal: 4, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => UserFilterDemo()),
                );
              },
              child: Padding(
                padding: EdgeInsets.all(8),
                child: Icon(
                  Icons.search_outlined,
                  color: Colors.white,
                  size: 24,
                ),
              ),
            ),
          ),
          Container(
            margin: EdgeInsets.symmetric(horizontal: 4, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => WishList()),
                );
              },
              child: Stack(
                children: <Widget>[
                  Padding(
                    padding: EdgeInsets.all(8),
                    child: Icon(
                      Icons.shopping_cart_outlined,
                      color: Colors.white,
                      size: 24,
                    ),
                  ),
                  if (GroceryAppConstant.groceryAppCartItemCount > 0)
                    Positioned(
                      right: 0,
                      top: 0,
                      child: Container(
                        padding: EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                             const Color.fromARGB(255, 214, 100, 149),
                                    const Color.fromARGB(255, 234, 110, 155)
                            ],
                          ),
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: GroceryAppColors.tela.withOpacity(0.3),
                              blurRadius: 4,
                              offset: Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Text(
                          '${GroceryAppConstant.groceryAppCartItemCount}',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
          SizedBox(width: 8),
        ],
        title: Text(
          widget.title.isEmpty ? "Products" : widget.title,
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
            letterSpacing: 0.5,
          ),
        ),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              GroceryAppColors.tela.withOpacity(0.05),
              Colors.white,
            ],
          ),
        ),
        child: CustomScrollView(slivers: <Widget>[
          // Modern Category Header
          SliverToBoxAdapter(
            child: Container(
              margin: EdgeInsets.all(16),
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                  colors: [
                    Colors.white,
                    GroceryAppColors.tela.withOpacity(0.05),
                  ],
                ),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: GroceryAppColors.tela.withOpacity(0.15),
                    blurRadius: 15,
                    offset: Offset(0, 5),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Container(
                    padding: EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                         const Color.fromARGB(255, 214, 100, 149),
                                    const Color.fromARGB(255, 234, 110, 155)
                        ],
                      ),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Icon(
                      Icons.category_outlined,
                      color: Colors.white,
                      size: 24,
                    ),
                  ),
                  SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.title.isEmpty ? "All Products" : widget.title,
                          style: TextStyle(
                            color: GroceryAppColors.telamoredeep,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          "Fresh and quality products",
                          style: TextStyle(
                            color: GroceryAppColors.tela,
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) => Container(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Container(
                  height: MediaQuery.of(context).size.height - 180,
                  child: PagewiseListView(
                      pageSize: PAGE_SIZE,
                      itemBuilder: this._itemBuilder,
                      pageFuture: (pageIndex) => getProductsForPage(
                          widget.id, (pageIndex! * PAGE_SIZE).toString())),
                ),
              ),
              childCount: 1,
            ),
          )
        ]),
      ),
    );
  }

  SharedPreferences? pref;

  Widget _itemBuilder(context, Products entry, _) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 6, vertical: 4),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Colors.white,
            Color(0xFFFAFAFA),
          ],
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: GroceryAppColors.tela.withOpacity(0.1),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: GroceryAppColors.tela.withOpacity(0.08),
            blurRadius: 12,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => ProductDetails(entry)),
          );
        },
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: EdgeInsets.all(12),
          child: Row(
            children: <Widget>[
              // Product Image with Modern Design
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  gradient: LinearGradient(
                    colors: [
                     const Color.fromARGB(255, 214, 100, 149),
                                    const Color.fromARGB(255, 234, 110, 155)
                    ],
                  ),
                  border: Border.all(
                    color: const Color.fromARGB(255, 214, 100, 149)
                        .withOpacity(0.2),
                    width: 1,
                  ),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: entry.img != null
                      ? Image.network(
                          GroceryAppConstant.Product_Imageurl + entry.img!,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [
                               const Color.fromARGB(255, 214, 100, 149),
                                    const Color.fromARGB(255, 234, 110, 155)
                                  ],
                                ),
                              ),
                              child: Center(
                                child: Icon(
                                  Icons.image_not_supported_outlined,
                                  color: GroceryAppColors.telamoredeep,
                                  size: 24,
                                ),
                              ),
                            );
                          },
                        )
                      : Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                               const Color.fromARGB(255, 214, 100, 149),
                                    const Color.fromARGB(255, 234, 110, 155)
                              ],
                            ),
                          ),
                          child: Center(
                            child: Icon(
                              Icons.shopping_bag_outlined,
                              color: GroceryAppColors.telamoredeep,
                              size: 24,
                            ),
                          ),
                        ),
                ),
              ),

              SizedBox(width: 12),

              // Product Details
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    // Product Name
                    Text(
                      entry.productName == null
                          ? 'Product Name'
                          : entry.productName ?? "",
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF2E2E2E),
                        height: 1.2,
                      ),
                    ),

                    SizedBox(height: 6),

                    // Price Section
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          '\u{20B9}${calDiscount(entry.buyPrice ?? "", entry.discount ?? "")}',
                          style: TextStyle(
                            color: GroceryAppColors.tela,
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                        if (entry.discount != null &&
                            entry.discount!.isNotEmpty &&
                            entry.discount != "0")
                          Text(
                            '\u{20B9}${entry.buyPrice}',
                            style: TextStyle(
                              fontWeight: FontWeight.w500,
                              fontSize: 10,
                              color: Colors.grey[500],
                              decoration: TextDecoration.lineThrough,
                            ),
                          ),
                      ],
                    ),

                    SizedBox(height: 3),

                    // Vendor Info
                    if (entry.productVendor != null &&
                        entry.productVendor!.isNotEmpty)
                      Container(
                        padding:
                            EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                        decoration: BoxDecoration(
                          color: GroceryAppColors.tela.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          entry.productVendor!,
                          style: TextStyle(
                            fontWeight: FontWeight.w500,
                            color: GroceryAppColors.telamoredeep,
                            fontSize: 10,
                          ),
                        ),
                      ),

                    SizedBox(height: 8), // Variant Selection (if available)
                    if (entry.p_id != null)
                      Container(
                        margin: EdgeInsets.only(bottom: 8),
                        child: InkWell(
                          onTap: () {
                            _displayDialog(context, entry.productIs!, entry);
                          },
                          child: Container(
                            padding: EdgeInsets.symmetric(
                                horizontal: 10, vertical: 6),
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: GroceryAppColors.tela.withOpacity(0.3),
                                width: 1,
                              ),
                              borderRadius: BorderRadius.circular(10),
                              color: GroceryAppColors.tela.withOpacity(0.05),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Expanded(
                                  child: Text(
                                    entry.youtube!.length > 1
                                        ? entry.youtube!.length > 12
                                            ? entry.youtube!.substring(0, 12) +
                                                ".."
                                            : entry.youtube ?? ""
                                        : textval,
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: GroceryAppColors.telamoredeep,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                                Icon(
                                  Icons.expand_more,
                                  color: GroceryAppColors.tela,
                                  size: 16,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),

                    // Quantity Controls and Add Button
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: <Widget>[
                        // Quantity Controls
                        Container(
                          decoration: BoxDecoration(
                            color: GroceryAppColors.tela.withOpacity(0.05),
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              color: GroceryAppColors.tela.withOpacity(0.3),
                              width: 1,
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              // Decrease Button
                              InkWell(
                                onTap: () {
                                  if (entry.count != "1") {
                                    setState(() {
                                      String quantity = entry.count ?? "";
                                      int totalquantity =
                                          int.parse(quantity) - 1;
                                      entry.count = totalquantity.toString();
                                    });
                                  }
                                },
                                child: Container(
                                  padding: EdgeInsets.all(6),
                                  child: Icon(
                                    Icons.remove,
                                    size: 14,
                                    color: GroceryAppColors.tela,
                                  ),
                                ),
                              ),

                              // Quantity Display
                              Container(
                                padding: EdgeInsets.symmetric(
                                    horizontal: 8, vertical: 6),
                                child: Text(
                                  entry.count != null
                                      ? '${entry.count}'
                                      : '$_count',
                                  style: TextStyle(
                                    color: GroceryAppColors.telamoredeep,
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),

                              // Increase Button
                              InkWell(
                                onTap: () {
                                  if (int.parse(entry.count ?? "") <=
                                      int.parse(entry.quantityInStock ?? "")) {
                                    setState(() {
                                      String quantity = entry.count ?? "";
                                      int totalquantity =
                                          int.parse(quantity) + 1;
                                      entry.count = totalquantity.toString();
                                    });
                                  } else {
                                    showLongToast(
                                        'Only ${entry.count} products in stock');
                                  }
                                },
                                child: Container(
                                  padding: EdgeInsets.all(6),
                                  child: Icon(
                                    Icons.add,
                                    size: 14,
                                    color: GroceryAppColors.tela,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                        // Add to Cart Button
                        Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                const Color.fromARGB(255, 214, 100, 149),
                                const Color.fromARGB(255, 234, 110, 155),
                              ],
                            ),
                            borderRadius: BorderRadius.circular(10),
                            boxShadow: [
                              BoxShadow(
                                color: GroceryAppColors.tela.withOpacity(0.3),
                                blurRadius: 6,
                                offset: Offset(0, 3),
                              ),
                            ],
                          ),
                          child: Material(
                            color: Colors.transparent,
                            child: InkWell(
                              onTap: () {
                                if (GroceryAppConstant.isLogin.toString ==
                                        "null" ||
                                    GroceryAppConstant.isLogin) {
                                  String mrp_price = calDiscount(
                                      entry.buyPrice ?? "",
                                      entry.discount ?? "");
                                  totalmrp = double.parse(mrp_price);

                                  double dicountValue =
                                      double.parse(entry.buyPrice ?? "") -
                                          totalmrp!;
                                  String gst_sgst =
                                      calGst(mrp_price, entry.sgst ?? "");
                                  String gst_cgst =
                                      calGst(mrp_price, entry.cgst ?? "");

                                  String adiscount = calDiscount(
                                      entry.buyPrice ?? "",
                                      entry.msrp != null
                                          ? entry.msrp ?? ""
                                          : "0");

                                  admindiscountprice =
                                      (double.parse(entry.buyPrice ?? "") -
                                          double.parse(adiscount));

                                  String color = "";
                                  String size = "";
                                  String? mv =
                                      pref!.getString("mvid".toString());

                                  _addToproducts(
                                      entry.productIs ?? "",
                                      entry.productName ?? "",
                                      entry.img!,
                                      int.parse(mrp_price),
                                      int.parse(entry.count ?? ""),
                                      color,
                                      size,
                                      entry.productDescription ?? "",
                                      gst_sgst,
                                      gst_cgst,
                                      entry.discount ?? "",
                                      dicountValue.toString(),
                                      entry.APMC ?? "",
                                      admindiscountprice.toString(),
                                      entry.buyPrice ?? "",
                                      entry.shipping ?? "",
                                      entry.quantityInStock ?? "",
                                      entry.youtube ?? "",
                                      entry.mv ?? "");
                                } else {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) => SignInPage()),
                                  );
                                }
                              },
                              borderRadius: BorderRadius.circular(10),
                              child: Padding(
                                padding: EdgeInsets.symmetric(
                                    horizontal: 12, vertical: 8),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      Icons.add_shopping_cart_outlined,
                                      color: Colors.white,
                                      size: 14,
                                    ),
                                    SizedBox(width: 3),
                                    Text(
                                      "ADD",
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 10,
                                        fontWeight: FontWeight.bold,
                                        letterSpacing: 0.5,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  checkmvid() async {
    pref = await SharedPreferences.getInstance();
  }

  Future<List<Products>> getProductsForPage(
      String categoryId, String startIndex) async {
    final products =
        await DatabaseHelper.getProductsByCategory(categoryId, startIndex);
    return products ?? [];
  }

  bool showFab = true;
  int total = 000;
  int actualprice = 200;
  double? mrp, totalmrp = 000;
  int _count = 1;
  String textval = "Select Variant";

  double? sgst1, cgst1, dicountValue, admindiscountprice;
  final DbProductManager dbmanager = new DbProductManager();

  showAlertDialog(BuildContext context, Products pro) {
    // Modern styled alert dialog
    Widget cancelButton = Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [GroceryAppColors.tela, GroceryAppColors.telamoredeep],
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: Text(
          "Yes, Replace",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
        onPressed: () {
          dbmanager.deleteallProducts();

          GroceryAppConstant.itemcount = 0;
          GroceryAppConstant.groceryAppCartItemCount = 0;
          groceryCartItemCount(GroceryAppConstant.groceryAppCartItemCount);

          String mrp_price =
              calDiscount(pro.buyPrice ?? "", pro.discount ?? "");
          totalmrp = double.parse(mrp_price);
          String color = "";
          String size = "";
          double dicountValue = double.parse(pro.buyPrice ?? "") - totalmrp!;
          String gst_sgst = calGst(mrp_price, pro.sgst ?? "");
          String gst_cgst = calGst(mrp_price, pro.cgst ?? "");
          String adiscount = calDiscount(
              pro.buyPrice ?? "", pro.msrp != null ? pro.msrp ?? "" : "0");
          admindiscountprice =
              (double.parse(pro.buyPrice ?? "") - double.parse(adiscount));

          pref?.setString("mvid", pro.mv ?? "");
          _addToproducts(
              pro.productIs ?? "",
              pro.productName ?? "",
              pro.img!,
              int.parse(mrp_price),
              int.parse(pro.count ?? ""),
              color,
              size,
              pro.productDescription ?? "",
              gst_sgst,
              gst_cgst,
              pro.discount ?? "",
              dicountValue.toString(),
              pro.APMC ?? "",
              admindiscountprice.toString(),
              pro.buyPrice ?? "",
              pro.shipping ?? "",
              pro.quantityInStock ?? "",
              pro.youtube ?? "",
              pro.mv ?? "");

          setState(() {
            GroceryAppConstant.groceryAppCartItemCount++;
            groceryCartItemCount(GroceryAppConstant.groceryAppCartItemCount);
          });

          Navigator.of(context).pop();
        },
      ),
    );

    Widget continueButton = Container(
      decoration: BoxDecoration(
        border: Border.all(color: GroceryAppColors.tela, width: 1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: TextButton(
        style: TextButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: Text(
          "No, Keep Current",
          style: TextStyle(
            color: GroceryAppColors.tela,
            fontWeight: FontWeight.w600,
          ),
        ),
        onPressed: () {
          Navigator.of(context).pop();
        },
      ),
    );

    // Modern alert dialog
    AlertDialog alert = AlertDialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      backgroundColor: Colors.white,
      title: Container(
        padding: EdgeInsets.only(bottom: 16),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: GroceryAppColors.tela.withOpacity(0.2),
              width: 1,
            ),
          ),
        ),
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(8),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    GroceryAppColors.tela,
                    GroceryAppColors.telamoredeep
                  ],
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                Icons.shopping_cart_outlined,
                color: Colors.white,
                size: 20,
              ),
            ),
            SizedBox(width: 12),
            Expanded(
              child: Text(
                "Replace Cart Items?",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: GroceryAppColors.telamoredeep,
                  fontSize: 18,
                ),
              ),
            ),
          ],
        ),
      ),
      content: Container(
        padding: EdgeInsets.symmetric(vertical: 8),
        child: Text(
          "Your cart contains items from a different vendor. Do you want to replace them with ${pro.productName}?",
          style: TextStyle(
            color: Color(0xFF666666),
            fontSize: 16,
            height: 1.4,
          ),
        ),
      ),
      actions: [
        Padding(
          padding: EdgeInsets.all(8),
          child: Row(
            children: [
              Expanded(child: continueButton),
              SizedBox(width: 12),
              Expanded(child: cancelButton),
            ],
          ),
        ),
      ],
    );

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return alert;
      },
    );
  }

  Widget getSelection(String name) {
    return Container(
      width: MediaQuery.of(context).size.width,
      margin: EdgeInsets.symmetric(vertical: 4),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          colors: [
            GroceryAppColors.tela.withOpacity(0.05),
            Colors.white,
          ],
        ),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: GroceryAppColors.tela.withOpacity(0.3),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: GroceryAppColors.tela.withOpacity(0.1),
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(6),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [GroceryAppColors.tela, GroceryAppColors.telamoredeep],
              ),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              Icons.local_offer_outlined,
              color: Colors.white,
              size: 16,
            ),
          ),
          SizedBox(width: 12),
          Expanded(
            child: Text(
              name,
              overflow: TextOverflow.ellipsis,
              maxLines: 2,
              style: TextStyle(
                fontSize: 16,
                color: GroceryAppColors.telamoredeep,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Icon(
            Icons.arrow_forward_ios,
            color: GroceryAppColors.tela,
            size: 16,
          ),
        ],
      ),
    );
  }

  _displayDialog(BuildContext context, String id, Products entry) async {
    return showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) {
          return AlertDialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            backgroundColor: Colors.white,
            title: Container(
              padding: EdgeInsets.only(bottom: 16),
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(
                    color: GroceryAppColors.tela.withOpacity(0.2),
                    width: 1,
                  ),
                ),
              ),
              child: Row(
                children: [
                  Container(
                    padding: EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          GroceryAppColors.tela,
                          GroceryAppColors.telamoredeep
                        ],
                      ),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      Icons.tune_outlined,
                      color: Colors.white,
                      size: 20,
                    ),
                  ),
                  SizedBox(width: 12),
                  Text(
                    'Select Variant',
                    style: TextStyle(
                      color: GroceryAppColors.telamoredeep,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            content: Container(
              width: double.maxFinite,
              constraints: BoxConstraints(maxHeight: 300),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    GroceryAppColors.tela.withOpacity(0.05),
                    Colors.white,
                  ],
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              padding: EdgeInsets.all(8),
              child: FutureBuilder(
                  future: getPvarient(id),
                  builder: (context, snapshot) {
                    if (snapshot.hasData) {
                      return ListView.builder(
                          scrollDirection: Axis.vertical,
                          itemCount: snapshot.data!.length,
                          itemBuilder: (BuildContext context, int index) {
                            return InkWell(
                              onTap: () {
                                setState(() {
                                  entry.buyPrice = snapshot.data![index].price;
                                  entry.discount =
                                      snapshot.data![index].discount;
                                  entry.youtube = snapshot.data![index].variant;
                                  Navigator.pop(context);
                                });
                              },
                              borderRadius: BorderRadius.circular(12),
                              child: getSelection(
                                  snapshot.data![index].variant ?? ""),
                            );
                          });
                    }
                    return Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            padding: EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [
                                  GroceryAppColors.tela.withOpacity(0.1),
                                  GroceryAppColors.telamoredeep
                                      .withOpacity(0.1),
                                ],
                              ),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: CircularProgressIndicator(
                              color: GroceryAppColors.tela,
                              strokeWidth: 3,
                            ),
                          ),
                          SizedBox(height: 16),
                          Text(
                            "Loading variants...",
                            style: TextStyle(
                              color: GroceryAppColors.telamoredeep,
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    );
                  }),
            ),
            actions: <Widget>[
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(8),
                child: Container(
                  decoration: BoxDecoration(
                    border: Border.all(color: GroceryAppColors.tela, width: 1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: TextButton(
                    style: TextButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      padding: EdgeInsets.symmetric(vertical: 12),
                    ),
                    child: Text(
                      'CANCEL',
                      style: TextStyle(
                        color: GroceryAppColors.tela,
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                      ),
                    ),
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                  ),
                ),
              ),
            ],
          );
        });
  }

  String calDiscount(String byprice, String discount2) {
    String returnStr;
    double discount = 0.0;
    returnStr = discount.toString();
    double byprice1 = double.parse(byprice);
    double discount1 = double.parse(discount2);

    discount = (byprice1 - (byprice1 * discount1) / 100.0);

    returnStr = discount.toStringAsFixed(GroceryAppConstant.val);
    print(returnStr);
    return returnStr;
  }
  // final DbProductManager dbmanager = new DbProductManager();

  ProductsCart? products2;
//cost_price=buyprice
  void _addToproducts(
      String pID,
      String p_name,
      String image,
      int price,
      int quantity,
      String c_val,
      String p_size,
      String p_disc,
      String sgst,
      String cgst,
      String discount,
      String dis_val,
      String adminper,
      String adminper_val,
      String cost_price,
      String shippingcharge,
      String totalQun,
      String varient,
      String mv) {
    dbmanager.getProductList1(pID).then((usersFromServe) {
      if (this.mounted) {
        setState(() {
          if (usersFromServe.length > 0) {
            ProductsCart existingItem = usersFromServe[0];
            int newQuantity = existingItem.pQuantity! + quantity;

            // Calculate new price based on unit price
            double unitPrice =
                double.parse(existingItem.pprice!) / existingItem.pQuantity!;
            double newPrice = unitPrice * newQuantity;

            existingItem.pQuantity = newQuantity;
            existingItem.pprice = newPrice.toStringAsFixed(2);

            dbmanager.updateStudent1(existingItem).then((id) {
              showLongToast("Product quantity updated in cart");
            });
          } else {
            ProductsCart st = new ProductsCart(
                pid: pID,
                pname: p_name,
                pimage: image,
                pprice: (price * quantity).toString(),
                pQuantity: quantity,
                pcolor: c_val,
                psize: p_size,
                pdiscription: p_disc,
                sgst: sgst,
                cgst: cgst,
                discount: discount,
                discountValue: dis_val,
                adminper: adminper,
                adminpricevalue: adminper_val,
                costPrice: cost_price,
                shipping: shippingcharge,
                totalQuantity: totalQun,
                varient: varient,
                mv: int.parse(mv));
            dbmanager.insertStudent(st).then((id) {
              showLongToast("Product added to your cart");
              setState(() {
                GroceryAppConstant.groceryAppCartItemCount++;
                groceryCartItemCount(
                    GroceryAppConstant.groceryAppCartItemCount);
                AppConstent.cc++;
                pref?.setInt("cc", AppConstent.cc);
              });
            });
          }
        });
      }
    });
  }

  String calGst(String byprice, String sgst) {
    String returnStr;
    double discount = 0.0;
    if (sgst.length > 1) {
      returnStr = discount.toString();
      double byprice1 = double.parse(byprice);
      print(sgst);

      double discount1 = double.parse(sgst);

      discount = ((byprice1 * discount1) / (100.0 + discount1));

      returnStr = discount.toStringAsFixed(2);
      print(returnStr);
      return returnStr;
    } else {
      return '0';
    }
  }

  void gatinfoCount() async {
    SharedPreferences pref = await SharedPreferences.getInstance();

    int? Count = pref.getInt("itemCount");
    setState(() {
      if (Count == null) {
        GroceryAppConstant.groceryAppCartItemCount = 0;
      } else {
        GroceryAppConstant.groceryAppCartItemCount = Count;
      }
      print(
          GroceryAppConstant.groceryAppCartItemCount.toString() + "itemCount");
    });
  }
}
