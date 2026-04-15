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
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        title: Text(
          "My Cart",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        iconTheme: IconThemeData(color: Colors.black),
        actions: [
          Center(
            child: Padding(
              padding: const EdgeInsets.only(right: 16.0),
              child: Text(
                '${GroceryAppConstant.itemcount} Items',
                style: TextStyle(color: Colors.grey, fontWeight: FontWeight.w600),
              ),
            ),
          )
        ],
      ),
      body: SafeArea(
        child: Column(
          children: <Widget>[
            Expanded(
                child: ListView.builder(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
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
                    onTap: () {},
                    child: Container(
                      margin: EdgeInsets.only(bottom: 12),
                      padding: EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.grey.shade200),
                      ),
                      child: Row(
                        children: <Widget>[
                          ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: Container(
                              width: 80,
                              height: 80,
                              color: Colors.grey.shade100,
                              child: item.pimage != null ? Image.network(
                                GroceryAppConstant.Product_Imageurl + item.pimage!,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) =>
                                    Icon(Icons.image, color: Colors.grey),
                              ) : Icon(Icons.image, color: Colors.grey),
                            ),
                          ),
                          SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Text(
                                  item.pname ?? "",
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.black,
                                  ),
                                ),
                                if (item.pcolor != null && item.pcolor!.isNotEmpty)
                                  Padding(
                                    padding: const EdgeInsets.only(top: 4),
                                    child: Text(
                                      'Color: ${item.pcolor}',
                                      style: TextStyle(color: Colors.grey[600], fontSize: 12),
                                    ),
                                  ),
                                if (item.psize != null && item.psize!.isNotEmpty)
                                  Padding(
                                    padding: const EdgeInsets.only(top: 4),
                                    child: Text(
                                      'Size: ${item.psize}',
                                      style: TextStyle(color: Colors.grey[600], fontSize: 12),
                                    ),
                                  ),
                                SizedBox(height: 8),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: <Widget>[
                                    Text(
                                      item.pprice == null
                                          ? '\u{20B9}100'
                                          : '\u{20B9}${double.parse(item.pprice ?? "").toStringAsFixed(2)}',
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 16,
                                      ),
                                    ),
                                    Row(
                                      children: <Widget>[
                                        InkWell(
                                          onTap: () {
                                            if (prodctlist1![index].quantity != 1) {
                                              setState(() {
                                                String pvalue = calDiscount1(item.costPrice ?? "", item.discount ?? "");
                                                double price = double.parse(pvalue);
                                                GroceryAppConstant.totalAmount = GroceryAppConstant.totalAmount - price;
                                                int quantity = item.pQuantity!;
                                                int totalqty = quantity - 1;
                                                double incrementprice = (price * totalqty);
                                                prodctlist1![index].price = incrementprice.toString();
                                                prodctlist1![index].quantity = totalqty;
                                                dbmanager.updateStudent(item);
                                              });
                                            }
                                          },
                                          child: Container(
                                            padding: EdgeInsets.all(4),
                                            decoration: BoxDecoration(
                                              color: Colors.grey.shade100,
                                              borderRadius: BorderRadius.circular(6),
                                              border: Border.all(color: Colors.grey.shade300),
                                            ),
                                            child: Icon(Icons.remove, size: 18, color: Colors.black),
                                          ),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.symmetric(horizontal: 12),
                                          child: Text(
                                            item.pQuantity == null ? '1' : '${prodctlist1![index].quantity}',
                                            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                                          ),
                                        ),
                                        InkWell(
                                          onTap: () {
                                            setState(() {
                                              String pvalue = calDiscount1(item.costPrice ?? "", item.discount ?? "");
                                              double price = double.parse(pvalue);
                                              GroceryAppConstant.totalAmount = GroceryAppConstant.totalAmount + price;

                                              int quantity = item.pQuantity!;
                                              int totalqty = quantity;
                                              if (quantity <= int.parse(prodctlist1![index].totalQuantity ?? "")) {
                                                totalqty = quantity + 1;
                                              } else {
                                                showLongToast('Only  ${quantity}  products in stock ');
                                              }

                                              double incrementprice = (price * totalqty);
                                              prodctlist1![index].price = incrementprice.toString();
                                              prodctlist1![index].quantity = totalqty;
                                              dbmanager.updateStudent(item);
                                            });
                                          },
                                          child: Container(
                                            padding: EdgeInsets.all(4),
                                            decoration: BoxDecoration(
                                              color: Colors.grey.shade100,
                                              borderRadius: BorderRadius.circular(6),
                                              border: Border.all(color: Colors.grey.shade300),
                                            ),
                                            child: Icon(Icons.add, size: 18, color: Colors.black),
                                          ),
                                        ),
                                      ],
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
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: Offset(0, -5),
          ),
        ],
      ),
      padding: EdgeInsets.all(20),
      child: Row(
        children: <Widget>[
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  "Total",
                  style: TextStyle(color: Colors.grey[600], fontSize: 13),
                ),
                Text(
                  '\u{20B9}${GroceryAppConstant.totalAmount.toStringAsFixed(2)}',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
          SizedBox(
            width: 180,
            height: 50,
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
                backgroundColor: Colors.black,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                elevation: 0,
              ),
              child: Text(
                "Checkout",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
    );
  }

  createHeader() {
    return Container();
  }

  createSubTitle() {
    return Container();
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
