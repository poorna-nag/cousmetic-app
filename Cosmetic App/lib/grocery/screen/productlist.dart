import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:royalmart/constent/app_constent.dart';
import 'package:royalmart/Auth/signin.dart';
import 'package:royalmart/grocery/BottomNavigation/wishlist.dart';
import 'package:royalmart/grocery/General/AppConstant.dart';
import 'package:royalmart/grocery/dbhelper/CarrtDbhelper.dart';
import 'package:royalmart/grocery/dbhelper/database_helper.dart';
import 'package:royalmart/grocery/model/productmodel.dart';
import 'package:royalmart/grocery/screen/SearchScreen.dart';
import 'package:royalmart/grocery/screen/detailpage.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProductList extends StatefulWidget {
  final String cat, title;
  const ProductList(this.cat, this.title) : super();

  @override
  _ProductListState createState() => _ProductListState();
}

class _ProductListState extends State<ProductList>
    with SingleTickerProviderStateMixin {
  bool showFab = true;
  int total = 000;
  int actualprice = 200;
  double? mrp, totalmrp = 000;
  int _count = 1;
  int cc = 0;
  double? sgst1, cgst1, dicountValue, admindiscountprice;

  List<Products> products1 = [];
  bool isLoading = true; // Add loading state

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

  void getcartCount() async {
    SharedPreferences pref = await SharedPreferences.getInstance();
    int? cCount = pref.getInt("cc");
    setState(() {
      // log("cart get count------------------->>$cCount");
      if (cCount == 0 || cCount! < 0) {
        cc = 0;
        AppConstent.cc = 0;
        // log(" AppConstent.cc------------------->>${AppConstent.cc}");
      } else {
        setState(() {
          cc = cCount;
          AppConstent.cc = cCount;
        });
      }
      // log("cart count------------------->>$cc");
    });
  }

  @override
  void initState() {
    super.initState();
    getcartCount();
    gatinfoCount();
    print(widget.title);
    print(widget.cat);

    if (widget.cat == "new") {
      DatabaseHelper.getTopProduct1(widget.cat, "1000").then((usersFromServe) {
        setState(() {
          products1 = usersFromServe!;
          isLoading = false;
        });
      }).catchError((error) {
        setState(() {
          isLoading = false;
        });
      });
    } else if (widget.cat == 'yes') {
      DatabaseHelper.getfeature('yes', "100").then((usersFromServe) {
        setState(() {
          products1 = usersFromServe!;
          isLoading = false;
        });
      }).catchError((error) {
        setState(() {
          isLoading = false;
        });
      });
    } else if (widget.cat.toLowerCase() == 'top') {
      // Handle trending products
      print("Fetching trending products with getTopProduct");
      DatabaseHelper.getTopProduct("top", "100").then((usersFromServe) {
        print("getTopProduct returned: ${usersFromServe?.length} products");
        setState(() {
          products1 = usersFromServe ?? [];
          isLoading = false;
          print("products1 length after setState: ${products1.length}");
        });
      }).catchError((error) {
        print("Error fetching trending products: $error");
        setState(() {
          isLoading = false;
        });
      });
    } else if (widget.cat.toLowerCase() == 'best') {
      // Handle best deals
      print("Fetching best deals with getTopProduct");
      DatabaseHelper.getTopProduct("best", "100").then((usersFromServe) {
        print("getTopProduct returned: ${usersFromServe?.length} products");
        setState(() {
          products1 = usersFromServe ?? [];
          isLoading = false;
          print("products1 length after setState: ${products1.length}");
        });
      }).catchError((error) {
        print("Error fetching best deals: $error");
        setState(() {
          isLoading = false;
        });
      });
    } else if (widget.cat.toLowerCase() == 'day') {
      // Handle deals of the day
      print("Fetching deals of the day with getTopProduct");
      DatabaseHelper.getTopProduct("day", "100").then((usersFromServe) {
        print("getTopProduct returned: ${usersFromServe?.length} products");
        setState(() {
          products1 = usersFromServe ?? [];
          isLoading = false;
          print("products1 length after setState: ${products1.length}");
        });
      }).catchError((error) {
        print("Error fetching deals of the day: $error");
        setState(() {
          isLoading = false;
        });
      });
    } else {
      // Use getProductsByCategory for product categories to call products/all API with cats= parameter
      print("Using getProductsByCategory with cat: ${widget.cat}");
      DatabaseHelper.getProductsByCategory(widget.cat, "100")
          .then((usersFromServe) {
        print(
            "getProductsByCategory returned: ${usersFromServe?.length} products");
        setState(() {
          products1 = usersFromServe ?? [];
          isLoading = false;
          print("products1 length after setState: ${products1.length}");
        });
      }).catchError((error) {
        print("Error in getProductsByCategory: $error");
        setState(() {
          isLoading = false;
        });
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    getcartCount();
    return DefaultTabController(
        length: 4,
        child: Scaffold(
          appBar: AppBar(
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
            elevation: 0,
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
                margin: EdgeInsets.all(8),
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
                      Icons.search,
                      color: Colors.white,
                      size: 20,
                    ),
                  ),
                ),
              ),
              Container(
                margin: EdgeInsets.all(8),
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
                          size: 20,
                        ),
                      ),
                      if (cc > 0)
                        Positioned(
                          right: 0,
                          top: 0,
                          child: Container(
                            padding: EdgeInsets.all(4),
                            decoration: BoxDecoration(
                              color: GroceryAppColors.tela,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            constraints: BoxConstraints(
                              minWidth: 18,
                              minHeight: 18,
                            ),
                            child: Text(
                              '$cc',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                              ),
                              textAlign: TextAlign.center,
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
                widget.title.isEmpty
                    ? GroceryAppConstant.appname
                    : widget.title,
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.5)),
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
            child: Column(
              children: <Widget>[
                // Modern Header Section
                Container(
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
                    boxShadow: [
                      BoxShadow(
                        color: GroceryAppColors.tela.withOpacity(0.1),
                        blurRadius: 10,
                        offset: Offset(0, 2),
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
                          Icons.inventory_2_outlined,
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
                              widget.title,
                              style: TextStyle(
                                color: GroceryAppColors.telamoredeep,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              isLoading
                                  ? "Loading..."
                                  : "${products1.length} products available",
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

                Expanded(
                  child: isLoading
                      ? Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                padding: EdgeInsets.all(16),
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [
                                      const Color.fromARGB(255, 214, 100, 149)
                                          .withOpacity(0.1),
                                      const Color.fromARGB(255, 234, 110, 155)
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
                                "Loading products...",
                                style: TextStyle(
                                  color: GroceryAppColors.telamoredeep,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        )
                      : products1.length > 0
                          ? ListView.builder(
                              padding: EdgeInsets.all(16),
                              shrinkWrap: true,
                              primary: false,
                              scrollDirection: Axis.vertical,
                              itemCount: products1.length,
                              itemBuilder: (BuildContext context, int index) {
                                return Container(
                                  margin: EdgeInsets.only(bottom: 16),
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      begin: Alignment.topLeft,
                                      end: Alignment.bottomRight,
                                      colors: [
                                        Colors.white,
                                        Color(0xFFFAFAFA),
                                      ],
                                    ),
                                    borderRadius: BorderRadius.circular(20),
                                    border: Border.all(
                                      color: GroceryAppColors.tela
                                          .withOpacity(0.1),
                                      width: 1,
                                    ),
                                    boxShadow: [
                                      BoxShadow(
                                        color: GroceryAppColors.tela
                                            .withOpacity(0.1),
                                        blurRadius: 15,
                                        offset: Offset(0, 5),
                                      ),
                                    ],
                                  ),
                                  child: Stack(
                                    children: [
                                      InkWell(
                                        onTap: () {
                                          Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                                builder: (context) =>
                                                    ProductDetails(
                                                        products1[index])),
                                          );
                                        },
                                        borderRadius: BorderRadius.circular(20),
                                        child: Padding(
                                          padding: EdgeInsets.all(16),
                                          child: Row(
                                            children: <Widget>[
                                              // Modern Product Image
                                              Container(
                                                width: 100,
                                                height: 100,
                                                decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(16),
                                                  gradient: LinearGradient(
                                                    colors: [
                                                      GroceryAppColors.tela
                                                          .withOpacity(0.1),
                                                      const Color.fromARGB(255, 214, 100, 149)
                                                          .withOpacity(0.1),
                                                      const Color.fromARGB(255, 234, 110, 155)
                                                          .withOpacity(0.05),
                                                    ],
                                                  ),
                                                  border: Border.all(
                                                    color: GroceryAppColors.tela
                                                        .withOpacity(0.2),
                                                    width: 2,
                                                  ),
                                                ),
                                                child: ClipRRect(
                                                  borderRadius:
                                                      BorderRadius.circular(14),
                                                  child:
                                                      products1[index].img !=
                                                              null
                                                          ? Image.network(
                                                              GroceryAppConstant
                                                                      .Product_Imageurl +
                                                                  products1[
                                                                          index]
                                                                      .img!,
                                                              fit: BoxFit.cover,
                                                              errorBuilder:
                                                                  (context,
                                                                      error,
                                                                      stackTrace) {
                                                                return Container(
                                                                  decoration:
                                                                      BoxDecoration(
                                                                    gradient:
                                                                        LinearGradient(
                                                                      colors: [
                                                                       const Color.fromARGB(255, 214, 100, 149),
                                    const Color.fromARGB(255, 234, 110, 155)
                                                                      ],
                                                                    ),
                                                                  ),
                                                                  child: Icon(
                                                                    Icons
                                                                        .image_not_supported_outlined,
                                                                    color: GroceryAppColors
                                                                        .telamoredeep,
                                                                    size: 32,
                                                                  ),
                                                                );
                                                              },
                                                            )
                                                          : Container(
                                                              decoration:
                                                                  BoxDecoration(
                                                                gradient:
                                                                    LinearGradient(
                                                                  colors: [
                                                                   const Color.fromARGB(255, 214, 100, 149),
                                    const Color.fromARGB(255, 234, 110, 155)
                                                                  ],
                                                                ),
                                                              ),
                                                              child: Icon(
                                                                Icons
                                                                    .shopping_bag_outlined,
                                                                color: GroceryAppColors
                                                                    .telamoredeep,
                                                                size: 32,
                                                              ),
                                                            ),
                                                ),
                                              ),
                                              SizedBox(width: 16),

                                              // Product Details
                                              Expanded(
                                                child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: <Widget>[
                                                    // Product Name
                                                    Text(
                                                      products1[index]
                                                              .productName ??
                                                          'Product Name',
                                                      maxLines: 2,
                                                      overflow:
                                                          TextOverflow.ellipsis,
                                                      style: TextStyle(
                                                        fontSize: 16,
                                                        fontWeight:
                                                            FontWeight.w600,
                                                        color:
                                                            Color(0xFF2E2E2E),
                                                        height: 1.3,
                                                      ),
                                                    ),
                                                    SizedBox(height: 8),

                                                    // Price Section
                                                    Row(
                                                      children: <Widget>[
                                                        Text(
                                                            '\u{20B9}${calDiscount(products1[index].buyPrice ?? "", products1[index].discount ?? "")}',
                                                            style: TextStyle(
                                                              color:
                                                                  GroceryAppColors
                                                                      .tela,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .bold,
                                                              fontSize: 18,
                                                            )),
                                                        SizedBox(width: 8),
                                                        if (products1[index]
                                                                .unit_type !=
                                                            null)
                                                          Text(
                                                            "/${products1[index].unit_type}",
                                                            style: TextStyle(
                                                              color: Colors
                                                                  .grey[600],
                                                              fontSize: 12,
                                                            ),
                                                          ),
                                                        SizedBox(width: 12),
                                                        Text(
                                                          '\u{20B9}${products1[index].buyPrice}',
                                                          style: TextStyle(
                                                            fontWeight:
                                                                FontWeight.w500,
                                                            color: Colors
                                                                .grey[500],
                                                            decoration:
                                                                TextDecoration
                                                                    .lineThrough,
                                                            fontSize: 14,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                    SizedBox(height: 12),

                                                    // Quantity and Add to Cart Section
                                                    Row(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .spaceBetween,
                                                      children: [
                                                        // Quantity Controls
                                                        Container(
                                                          decoration:
                                                              BoxDecoration(
                                                            color:
                                                                GroceryAppColors
                                                                    .tela
                                                                    .withOpacity(
                                                                        0.05),
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        12),
                                                            border: Border.all(
                                                              color: GroceryAppColors
                                                                  .tela
                                                                  .withOpacity(
                                                                      0.3),
                                                              width: 1,
                                                            ),
                                                          ),
                                                          child: Row(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .min,
                                                            children: [
                                                              InkWell(
                                                                onTap: () {
                                                                  if (products1[
                                                                              index]
                                                                          .count !=
                                                                      "1") {
                                                                    setState(
                                                                        () {
                                                                      String
                                                                          quantity =
                                                                          products1[index].count ??
                                                                              "";
                                                                      int totalquantity =
                                                                          int.parse(quantity) -
                                                                              1;
                                                                      products1[index]
                                                                              .count =
                                                                          totalquantity
                                                                              .toString();
                                                                    });
                                                                  }
                                                                },
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            12),
                                                                child:
                                                                    Container(
                                                                  padding:
                                                                      EdgeInsets
                                                                          .all(
                                                                              8),
                                                                  child: Icon(
                                                                    Icons
                                                                        .remove,
                                                                    size: 16,
                                                                    color: GroceryAppColors
                                                                        .telamoredeep,
                                                                  ),
                                                                ),
                                                              ),
                                                              Container(
                                                                padding: EdgeInsets
                                                                    .symmetric(
                                                                        horizontal:
                                                                            12,
                                                                        vertical:
                                                                            8),
                                                                child: Text(
                                                                  products1[index]
                                                                              .count !=
                                                                          null
                                                                      ? '${products1[index].count}'
                                                                      : '$_count',
                                                                  style:
                                                                      TextStyle(
                                                                    color: GroceryAppColors
                                                                        .telamoredeep,
                                                                    fontSize:
                                                                        16,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .bold,
                                                                  ),
                                                                ),
                                                              ),
                                                              InkWell(
                                                                onTap: () {
                                                                  if (int.parse(
                                                                          products1[index].count ??
                                                                              "") <=
                                                                      int.parse(
                                                                          products1[index].quantityInStock ??
                                                                              "")) {
                                                                    setState(
                                                                        () {
                                                                      String
                                                                          quantity =
                                                                          products1[index].count ??
                                                                              "";
                                                                      int totalquantity =
                                                                          int.parse(quantity) +
                                                                              1;
                                                                      products1[index]
                                                                              .count =
                                                                          totalquantity
                                                                              .toString();
                                                                    });
                                                                  } else {
                                                                    showLongToast(
                                                                        'Only  ${products1[index].count}  products in stock ');
                                                                  }
                                                                },
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            12),
                                                                child:
                                                                    Container(
                                                                  padding:
                                                                      EdgeInsets
                                                                          .all(
                                                                              8),
                                                                  child: Icon(
                                                                    Icons.add,
                                                                    size: 16,
                                                                    color: GroceryAppColors
                                                                        .telamoredeep,
                                                                  ),
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        ),

                                                        // Add to Cart Button
                                                        Container(
                                                          decoration:
                                                              BoxDecoration(
                                                            gradient:
                                                                LinearGradient(
                                                              colors: [
                                                               const Color.fromARGB(255, 214, 100, 149),
                                    const Color.fromARGB(255, 234, 110, 155)
                                                              ],
                                                            ),
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        12),
                                                            boxShadow: [
                                                              BoxShadow(
                                                                color: GroceryAppColors
                                                                    .tela
                                                                    .withOpacity(
                                                                        0.3),
                                                                blurRadius: 8,
                                                                offset: Offset(
                                                                    0, 4),
                                                              ),
                                                            ],
                                                          ),
                                                          child: Material(
                                                            color: Colors
                                                                .transparent,
                                                            child: InkWell(
                                                              onTap: () async {
                                                                SharedPreferences
                                                                    pref =
                                                                    await SharedPreferences
                                                                        .getInstance();
                                                                if (GroceryAppConstant
                                                                    .isLogin) {
                                                                  String mrp_price = calDiscount(
                                                                      products1[index]
                                                                              .buyPrice ??
                                                                          "",
                                                                      products1[index]
                                                                              .discount ??
                                                                          "");
                                                                  totalmrp =
                                                                      double.parse(
                                                                          mrp_price);

                                                                  double
                                                                      dicountValue =
                                                                      double.parse(products1[index].buyPrice ??
                                                                              "") -
                                                                          totalmrp!;
                                                                  String gst_sgst = calGst(
                                                                      mrp_price,
                                                                      products1[index]
                                                                              .sgst ??
                                                                          "");
                                                                  String gst_cgst = calGst(
                                                                      mrp_price,
                                                                      products1[index]
                                                                              .cgst ??
                                                                          "");

                                                                  String adiscount = calDiscount(
                                                                      products1[index]
                                                                              .buyPrice ??
                                                                          "",
                                                                      products1[index].msrp !=
                                                                              null
                                                                          ? products1[index].msrp ??
                                                                              ""
                                                                          : "0");

                                                                  admindiscountprice = (double.parse(
                                                                          products1[index].buyPrice ??
                                                                              "") -
                                                                      double.parse(
                                                                          adiscount));

                                                                  String color =
                                                                      "";
                                                                  String size =
                                                                      "";
                                                                  _addToproducts(
                                                                      products1[index].productIs ??
                                                                          "",
                                                                      products1[index].productName ??
                                                                          "",
                                                                      products1[index].img ??
                                                                          "",
                                                                      int.parse(
                                                                          mrp_price),
                                                                      int.parse(
                                                                          products1[index].count ??
                                                                              ""),
                                                                      color,
                                                                      size,
                                                                      products1[index]
                                                                              .productDescription ??
                                                                          "",
                                                                      gst_sgst,
                                                                      gst_cgst,
                                                                      products1[index]
                                                                              .discount ??
                                                                          "",
                                                                      dicountValue
                                                                          .toString(),
                                                                      products1[index]
                                                                              .APMC ??
                                                                          "",
                                                                      admindiscountprice
                                                                          .toString(),
                                                                      products1[index]
                                                                              .buyPrice ??
                                                                          "",
                                                                      products1[index]
                                                                              .shipping ??
                                                                          "",
                                                                      products1[index]
                                                                              .quantityInStock ??
                                                                          "");

                                                                  setState(() {
                                                                    GroceryAppConstant
                                                                        .groceryAppCartItemCount++;
                                                                    groceryCartItemCount(
                                                                        GroceryAppConstant
                                                                            .groceryAppCartItemCount);
                                                                  });
                                                                  setState(() {
                                                                    AppConstent
                                                                        .cc++;
                                                                    pref.setInt(
                                                                        "cc",
                                                                        AppConstent
                                                                            .cc);
                                                                  });
                                                                } else {
                                                                  Navigator
                                                                      .push(
                                                                    context,
                                                                    MaterialPageRoute(
                                                                        builder:
                                                                            (context) =>
                                                                                SignInPage()),
                                                                  );
                                                                }
                                                              },
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          12),
                                                              child: Padding(
                                                                padding: EdgeInsets
                                                                    .symmetric(
                                                                        horizontal:
                                                                            16,
                                                                        vertical:
                                                                            10),
                                                                child: Row(
                                                                  mainAxisSize:
                                                                      MainAxisSize
                                                                          .min,
                                                                  children: [
                                                                    Icon(
                                                                      Icons
                                                                          .shopping_cart_outlined,
                                                                      color: Colors
                                                                          .white,
                                                                      size: 16,
                                                                    ),
                                                                    SizedBox(
                                                                        width:
                                                                            6),
                                                                    Text(
                                                                      "ADD",
                                                                      style:
                                                                          TextStyle(
                                                                        color: Colors
                                                                            .white,
                                                                        fontSize:
                                                                            12,
                                                                        fontWeight:
                                                                            FontWeight.bold,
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

                                      // Discount Badge
                                      if (double.parse(
                                              products1[index].discount ?? "") >
                                          0)
                                        Positioned(
                                          top: 8,
                                          right: 8,
                                          child: Container(
                                            padding: EdgeInsets.symmetric(
                                                horizontal: 8, vertical: 4),
                                            decoration: BoxDecoration(
                                              gradient: LinearGradient(
                                                colors: [
                                                  Color(0xFFFF5722),
                                                  Color(0xFFE64A19),
                                                ],
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(12),
                                            ),
                                            child: Text(
                                              '${products1[index].discount}% OFF',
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
                                );
                              },
                            )
                          : Center(
                              child: Container(
                                padding: EdgeInsets.all(32),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Container(
                                      padding: EdgeInsets.all(24),
                                      decoration: BoxDecoration(
                                        gradient: LinearGradient(
                                          colors: [
                                            GroceryAppColors.tela
                                                .withOpacity(0.1),
                                            GroceryAppColors.telamoredeep
                                                .withOpacity(0.05),
                                          ],
                                        ),
                                        borderRadius: BorderRadius.circular(20),
                                      ),
                                      child: Icon(
                                        Icons.shopping_bag_outlined,
                                        size: 64,
                                        color: GroceryAppColors.tela,
                                      ),
                                    ),
                                    SizedBox(height: 24),
                                    Text(
                                      "No products found",
                                      style: TextStyle(
                                        fontSize: 20,
                                        color: GroceryAppColors.telamoredeep,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    SizedBox(height: 8),
                                    Text(
                                      "Try exploring other categories",
                                      style: TextStyle(
                                        fontSize: 14,
                                        color: GroceryAppColors.tela,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                ),
              ],
            ),
          ),
        ));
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

  final DbProductManager dbmanager = new DbProductManager();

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
      String totalQun) {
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
                totalQuantity: totalQun);
            dbmanager.insertStudent(st).then((id) => {
                  showLongToast("Product added to your cart"),
                  print(' Added to Db ${id}'),
                  setState(() {
                    GroceryAppConstant.groceryAppCartItemCount++;
                    groceryCartItemCount(
                        GroceryAppConstant.groceryAppCartItemCount);
                    AppConstent.cc++;
                    SharedPreferences.getInstance().then((pref) {
                      pref.setInt("cc", AppConstent.cc);
                    });
                  }),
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

  void showLongToast(String message) {
    // Show a SnackBar instead of toast for better integration
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: Duration(seconds: 2),
        backgroundColor: GroceryAppColors.tela,
      ),
    );
  }

  void groceryCartItemCount(int count) async {
    SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setInt("itemCount", count);
  }
}
