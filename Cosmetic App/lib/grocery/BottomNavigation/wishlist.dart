import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:royalmart/constent/app_constent.dart';
import 'package:royalmart/grocery/General/AppConstant.dart';
import 'package:royalmart/grocery/dbhelper/CarrtDbhelper.dart';
import 'package:royalmart/grocery/screen/ShowAddress.dart';

import 'package:shared_preferences/shared_preferences.dart';

class WishList extends StatefulWidget {
  final bool? check;

  const WishList({Key? key, this.check}) : super(key: key);
  @override
  WishlistState createState() => WishlistState();
}

class WishlistState extends State<WishList> {
  final DbProductManager dbmanager = new DbProductManager();
  static List<ProductsCart>? prodctlist;
  static List<ProductsCart>? prodctlist1;
  double totalamount = 0;

  bool islogin = false;
  int? totalquantity;
  void gatinfo() async {
    SharedPreferences pref = await SharedPreferences.getInstance();
    islogin = pref.getBool("isLogin")!;
    setState(() {
      GroceryAppConstant.isLogin = islogin;
    });
  }

  @override
  void initState() {
//    openDBBB();
    super.initState();
    gatinfo();
    dbmanager.getProductList().then((usersFromServe) {
      print("CART ITEMS FETCHED");
      if (this.mounted) {
        print("OBJECT IS MOUNTED");
        setState(() {
          print("server list ===>" + usersFromServe.toString());
          prodctlist1 = usersFromServe;
          print(prodctlist1.toString());
          for (var i = 0; i < prodctlist1!.length; i++) {
            print(prodctlist1![i].pprice);
            totalamount =
                totalamount + double.parse(prodctlist1![i].pprice ?? "");
          }

          GroceryAppConstant.totalAmount = totalamount;
          GroceryAppConstant.itemcount = prodctlist1!.length;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
            createHeader(),
            createSubTitle(),
            Expanded(
                child: ListView.builder(
              itemCount: prodctlist1 == null ? 0 : prodctlist1!.length,
              itemBuilder: (BuildContext context, int index) {
                ProductsCart item = prodctlist1![index];

                return Dismissible(
                  key: Key(UniqueKey().toString()),
                  onDismissed: (direction) async {
                    SharedPreferences pref =
                        await SharedPreferences.getInstance();
                    if (direction == DismissDirection.endToStart) {
                      dbmanager.deleteProducts(item.id!);

                      // Then show a snackbar.
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                          content: Text(" Product is remove"),
                          duration: Duration(seconds: 1)));
                    } else {
                      dbmanager.deleteProducts(item.id!);
                      setState(() {
//                        Constant.itemcount--;
////                              Constant.totalAmount= Constant.totalAmount-double.parse(item.pprice);
//                        Constant.carditemCount--;
//                        cartItemcount(Constant.carditemCount);
                      });

                      // Then show a snackbar.
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                          content: Text(" Product is remove "),
                          duration: Duration(seconds: 1)));
                    }
                    // Remove the item from the data source.
                    setState(() {
                      prodctlist1!.removeAt(index);
                      GroceryAppConstant.totalAmount =
                          GroceryAppConstant.totalAmount -
                              double.parse(item.pprice!);
                      GroceryAppConstant.itemcount--;

                      setState(() {
                        AppConstent.cc--;

                        pref.setInt("cc", AppConstent.cc);
                      });

                      GroceryAppConstant.groceryAppCartItemCount--;
                      groceryCartItemCount(
                          GroceryAppConstant.groceryAppCartItemCount);
                    });
                  },
                  // Show a red background as the item is swiped away.
                  background: Container(
                    decoration: BoxDecoration(color: Color(0xFFE91E63)),
                    padding: EdgeInsets.all(5.0),
                    child: Row(
                      children: <Widget>[
                        Padding(
                          padding: const EdgeInsets.only(left: 20.0),
                          child: Icon(Icons.delete, color: Colors.white),
                        ),
                      ],
                    ),
                  ),
                  secondaryBackground: Container(
                    height: 100.0,
                    decoration: BoxDecoration(color: Color(0xFFE91E63)),
                    padding: EdgeInsets.all(5.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: <Widget>[
                        Padding(
                          padding: const EdgeInsets.only(right: 20.0),
                          child: Icon(Icons.delete, color: Colors.white),
                        ),
                      ],
                    ),
                  ),
                  child: InkWell(
                      onTap: () {
//                Navigator.push(
//                  context,
//                  MaterialPageRoute(builder: (context) => ProductDetails()),
//                );
                      },
                      child: Stack(
                        children: <Widget>[
                          Container(
                            margin:
                                EdgeInsets.only(left: 10, right: 10, top: 16),
                            child: Card(
                              child: Row(
                                children: <Widget>[
                                  Container(
                                    margin: EdgeInsets.only(
                                        right: 0, left: 4, top: 8, bottom: 8),
                                    width: 110,
                                    height: 130,
                                    decoration: BoxDecoration(
                                        border: Border.all(
                                            color: GroceryAppColors.tela),
                                        borderRadius: BorderRadius.all(
                                            Radius.circular(14)),
                                        color: Color(0xFFFCE4EC),
                                        image: DecorationImage(
                                            fit: BoxFit.fill,
                                            image: NetworkImage(
                                              GroceryAppConstant
                                                      .Product_Imageurl +
                                                  item.pimage!,
                                            ))),
                                  ),
                                  Expanded(
                                    child: Container(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Column(
                                        mainAxisSize: MainAxisSize.max,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: <Widget>[
                                          Container(
                                            padding: EdgeInsets.only(
                                                right: 8, top: 4),
                                            child: Text(
                                              item.pname == null
                                                  ? 'name'
                                                  : item.pname ?? "",
                                              maxLines: 2,
                                              softWrap: true,
                                              style: TextStyle(
                                                      fontSize: 18,
                                                      fontWeight:
                                                          FontWeight.w400,
                                                      color: Colors.black)
                                                  .copyWith(fontSize: 14),
                                            ),
                                          ),
                                          SizedBox(height: 6),
                                          item.pcolor != null
                                              ? item.pcolor!.length > 0
                                                  ? Text(
                                                      'COLOR ${item.pcolor}',
                                                      style: TextStyle(
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w400,
                                                              color:
                                                                  Colors.black)
                                                          .copyWith(
                                                              color:
                                                                  Colors.grey,
                                                              fontSize: 14),
                                                    )
                                                  : Row()
                                              : Row(),
                                          SizedBox(height: 6),
                                          item.psize != null
                                              ? item.psize!.length > 0
                                                  ? Text(
                                                      'Size ${item.psize}',
                                                      style: TextStyle(
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w400,
                                                              color:
                                                                  Colors.black)
                                                          .copyWith(
                                                              color:
                                                                  Colors.grey,
                                                              fontSize: 14),
                                                    )
                                                  : Row()
                                              : Row(),
                                          Container(
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: <Widget>[
                                                Text(
                                                  item.pprice == null
                                                      ? '100'
                                                      : '\u{20B9} ${double.parse(item.pprice ?? "").toStringAsFixed(2)}',
                                                  style: TextStyle(
                                                    color:
                                                        GroceryAppColors.tela,
                                                    fontWeight: FontWeight.w700,
                                                    fontSize: 16,
                                                  ),
                                                ),
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.all(8.0),
                                                  child: Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .center,
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment.end,
                                                    children: <Widget>[
                                                      InkWell(
                                                        onTap: () {
                                                          if (prodctlist1![
                                                                      index]
                                                                  .quantity !=
                                                              1) {
                                                            setState(() {
                                                              String pvalue =
                                                                  calDiscount1(
                                                                      item.costPrice ??
                                                                          "",
                                                                      item.discount ??
                                                                          "");
                                                              double price =
                                                                  double.parse(
                                                                      pvalue);
                                                              GroceryAppConstant
                                                                      .totalAmount =
                                                                  GroceryAppConstant
                                                                          .totalAmount -
                                                                      price;
                                                              int quantity = item
                                                                  .pQuantity!;
                                                              int totalquantity =
                                                                  quantity - 1;
                                                              double
                                                                  incrementprice =
                                                                  (price *
                                                                      totalquantity);
                                                              prodctlist1![
                                                                          index]
                                                                      .price =
                                                                  incrementprice
                                                                      .toString();
                                                              prodctlist1![
                                                                          index]
                                                                      .quantity =
                                                                  totalquantity;
                                                              dbmanager
                                                                  .updateStudent(
                                                                      item);
                                                            });
                                                          }
                                                        },
                                                        child: Container(
                                                          decoration:
                                                              BoxDecoration(
                                                            color:
                                                                GroceryAppColors
                                                                    .tela
                                                                    .withOpacity(
                                                                        0.08),
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        8),
                                                          ),
                                                          padding:
                                                              EdgeInsets.all(6),
                                                          child: Icon(
                                                            Icons.remove,
                                                            size: 20,
                                                            color:
                                                                GroceryAppColors
                                                                    .tela,
                                                          ),
                                                        ),
                                                      ),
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
                                                                  .circular(6),
                                                          border: Border.all(
                                                            color:
                                                                GroceryAppColors
                                                                    .tela
                                                                    .withOpacity(
                                                                        0.2),
                                                            width: 1,
                                                          ),
                                                        ),
                                                        padding:
                                                            const EdgeInsets
                                                                .symmetric(
                                                          horizontal: 14,
                                                          vertical: 6,
                                                        ),
                                                        child: Text(
                                                          item.pQuantity == null
                                                              ? '1'
                                                              : '${prodctlist1![index].quantity}',
                                                          style: TextStyle(
                                                            fontWeight:
                                                                FontWeight.w600,
                                                            color:
                                                                GroceryAppColors
                                                                    .telamoredeep,
                                                            fontSize: 13,
                                                          ),
                                                        ),
                                                      ),
                                                      InkWell(
                                                        onTap: () {
                                                          setState(() {
                                                            String pvalue =
                                                                calDiscount1(
                                                                    item.costPrice ??
                                                                        "",
                                                                    item.discount ??
                                                                        "");
                                                            double price =
                                                                double.parse(
                                                                    pvalue);
                                                            GroceryAppConstant
                                                                    .totalAmount =
                                                                GroceryAppConstant
                                                                        .totalAmount +
                                                                    price;

                                                            int quantity =
                                                                item.pQuantity!;
                                                            if (quantity <=
                                                                int.parse(prodctlist1![
                                                                            index]
                                                                        .totalQuantity ??
                                                                    "")) {
                                                              totalquantity =
                                                                  quantity + 1;
                                                            } else {
                                                              showLongToast(
                                                                  'Only  ${quantity}  products in stock ');
                                                            }

                                                            double
                                                                incrementprice =
                                                                (price *
                                                                    totalquantity!);
                                                            prodctlist1![index]
                                                                    .price =
                                                                incrementprice
                                                                    .toString();
                                                            prodctlist1![index]
                                                                    .quantity =
                                                                totalquantity!;
                                                            dbmanager
                                                                .updateStudent(
                                                                    item);
                                                          });
                                                        },
                                                        child: Container(
                                                          decoration:
                                                              BoxDecoration(
                                                            color:
                                                                GroceryAppColors
                                                                    .tela
                                                                    .withOpacity(
                                                                        0.08),
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        8),
                                                          ),
                                                          padding:
                                                              EdgeInsets.all(6),
                                                          child: Icon(
                                                            Icons.add,
                                                            size: 20,
                                                            color:
                                                                GroceryAppColors
                                                                    .tela,
                                                          ),
                                                        ),
                                                      )
                                                    ],
                                                  ),
                                                )
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    flex: 100,
                                  )
                                ],
                              ),
                            ),
                          ),
                          Align(
                            alignment: Alignment.topRight,
                            child: Container(
                              width: 28,
                              height: 28,
                              alignment: Alignment.center,
                              margin: EdgeInsets.only(right: 14, top: 10),
                              child: InkWell(
                                onTap: () async {
                                  SharedPreferences pref =
                                      await SharedPreferences.getInstance();
                                  setState(() {
                                    dbmanager.deleteProducts(item.id!);
                                    ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(
                                            content: Text(" Product is remove"),
                                            duration: Duration(seconds: 1)));
                                    prodctlist1!.removeAt(index);
                                    GroceryAppConstant.itemcount--;
                                    GroceryAppConstant.carditemCount--;
                                    GroceryAppConstant.totalAmount =
                                        GroceryAppConstant.totalAmount -
                                            double.parse(item.pprice ?? "");
                                    GroceryAppConstant
                                                .groceryAppCartItemCount <=
                                            0
                                        ? GroceryAppConstant
                                            .groceryAppCartItemCount = 0
                                        : GroceryAppConstant
                                            .groceryAppCartItemCount--;

                                    log(GroceryAppConstant
                                        .groceryAppCartItemCount
                                        .toString());
                                    groceryCartItemCount(GroceryAppConstant
                                        .groceryAppCartItemCount);

                                    setState(() {
                                      AppConstent.cc--;

                                      if (AppConstent.cc == 0 ||
                                          AppConstent.cc < 0) {
                                        AppConstent.cc = 0;
                                      }
                                      log(AppConstent.cc.toString());

                                      pref.setInt("cc", AppConstent.cc);
                                    });
                                  });
                                },
                                child: Icon(
                                  Icons.close,
                                  color: Colors.white,
                                  size: 18,
                                ),
                              ),
                              decoration: BoxDecoration(
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(6)),
                                  gradient: LinearGradient(
                                    colors: [
                                      Color(0xFFE91E63),
                                      Color(0xFFC2185B),
                                    ],
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Color(0xFFE91E63).withOpacity(0.3),
                                      blurRadius: 6,
                                      offset: Offset(0, 2),
                                    ),
                                  ]),
                            ),
                          )
                        ],
                      )),
                );
              },
            )),
            footer(context),
          ],
        ),
      ),
    );
  }

  footer(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: GroceryAppColors.tela.withOpacity(0.1),
            blurRadius: 12,
            offset: Offset(0, -4),
          ),
        ],
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(24),
          topRight: Radius.circular(24),
        ),
      ),
      padding: EdgeInsets.symmetric(vertical: 16, horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.end,
        children: <Widget>[
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Text(
                "Total Amount",
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: GroceryAppColors.telamoredeep,
                  fontSize: 16,
                  letterSpacing: 0.3,
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      GroceryAppColors.tela.withOpacity(0.1),
                      GroceryAppColors.telamoredeep.withOpacity(0.05),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: GroceryAppColors.tela.withOpacity(0.2),
                    width: 1,
                  ),
                ),
                child: Text(
                  '\u{20B9} ${GroceryAppConstant.totalAmount.toStringAsFixed(2)}',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: GroceryAppColors.tela,
                    fontSize: 18,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 14),
          Container(
            height: 50,
            width: double.infinity,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  const Color.fromARGB(255, 243, 45, 81),
                  const Color.fromARGB(255, 243, 74, 130),
                ],
              ),
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: GroceryAppColors.tela.withOpacity(0.3),
                  blurRadius: 8,
                  offset: Offset(0, 4),
                ),
              ],
            ),
            child: ElevatedButton(
              onPressed: () {
                if (GroceryAppConstant.itemcount > 0) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => ShowAddress("0")),
                  );
                } else {
                  showLongToast('Please add some products first!...');
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.transparent,
                shadowColor: Colors.transparent,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.shopping_bag_rounded,
                    color: Colors.white,
                    size: 20,
                  ),
                  SizedBox(width: 8),
                  Text(
                    "Proceed to Checkout",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.3,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  createHeader() {
    return Container(
      alignment: Alignment.center,
      padding: EdgeInsets.symmetric(vertical: 12),
      margin: EdgeInsets.only(left: 12, right: 12, top: 35, bottom: 4),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            const Color.fromARGB(255, 241, 64, 123),
            const Color.fromARGB(255, 223, 72, 112),
          ],
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: GroceryAppColors.tela.withOpacity(0.3),
            blurRadius: 8,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.shopping_cart_rounded,
            color: Colors.white,
            size: 22,
          ),
          SizedBox(width: 10),
          Text(
            "MY BEAUTY CART",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              letterSpacing: 1.2,
            ),
          ),
        ],
      ),
    );
  }

  createSubTitle() {
    return Container(
      alignment: Alignment.center,
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      margin: EdgeInsets.only(left: 12, right: 12, top: 8, bottom: 8),
      decoration: BoxDecoration(
        color: GroceryAppColors.tela.withOpacity(0.08),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: GroceryAppColors.tela.withOpacity(0.2),
          width: 1,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: GroceryAppColors.tela,
              shape: BoxShape.circle,
            ),
            child: Text(
              '${GroceryAppConstant.itemcount}',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
          SizedBox(width: 8),
          Text(
            '${GroceryAppConstant.itemcount == 1 ? "Item" : "Items"} in Cart',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: GroceryAppColors.telamoredeep,
              letterSpacing: 0.3,
            ),
          ),
        ],
      ),
    );
  }

  String calDiscount1(String byprice, String discount2) {
    String returnStr;
    double discount = 0.0;
    returnStr = discount.toString();
    double byprice1 = double.parse(byprice);
    double discount1 = double.parse(discount2);

    discount = (byprice1 - (byprice1 * discount1) / 100.0);

    returnStr = discount.toStringAsFixed(2);
    print(returnStr);
    return returnStr;
  }

  String calDiscount(String totalamount) {
    setState(() {
      GroceryAppConstant.totalAmount = double.parse(totalamount);
    });
    return GroceryAppConstant.totalAmount.toStringAsFixed(2).toString();
  }
}
