import 'package:flutter/material.dart';
import 'package:royalmart/Auth/signin.dart';
import 'package:royalmart/General/AppConstant.dart' hide showLongToast;
import 'package:royalmart/grocery/General/AppConstant.dart';
import 'package:royalmart/StyleDecoration/styleDecoration.dart';
import 'package:royalmart/dbhelper/CarrtDbhelper.dart';
import 'package:royalmart/screen/ShowAddress.dart';

import 'package:shared_preferences/shared_preferences.dart';

class WishList extends StatefulWidget {
  @override
  WishlistState createState() => WishlistState();
}

class WishlistState extends State<WishList> {
  final DbProductManager dbmanager = new DbProductManager();
  static List<ProductsCart>? prodctlist;
  static List<ProductsCart>? prodctlist1;
  double totalamount = 0;
  int? totalquantity;
  int? _count = 1;
  bool? islogin = false;

  void gatinfo() async {
    SharedPreferences pref = await SharedPreferences.getInstance();
    islogin = pref.get("isLogin") as bool?;
    setState(() {
      FoodAppConstant.isLogin = islogin!;
    });
  }

  @override
  void initState() {
//    openDBBB();
    super.initState();
    gatinfo();
    dbmanager.getProductList().then((usersFromServe) {
      if (this.mounted) {
        setState(() {
          prodctlist1 = usersFromServe;
          for (var i = 0; i < prodctlist1!.length; i++) {
            print(prodctlist1![i].pprice);
            totalamount =
                totalamount + double.parse(prodctlist1![i].pprice ?? "");
          }

          FoodAppConstant.totalAmount = totalamount;
          FoodAppConstant.itemcount = prodctlist1!.length;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: GroceryAppColors.tela.withOpacity(0.05),
      body: SafeArea(
        child: Column(
          children: <Widget>[
            createHeader(),
            createSubTitle(),
            Expanded(
                child: prodctlist1 == null || prodctlist1!.isEmpty
                    ? _buildEmptyWishlist()
                    : ListView.builder(
                        padding:
                            EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        itemCount: prodctlist1!.length,
                        itemBuilder: (BuildContext context, int index) {
                          ProductsCart item = prodctlist1![index];

                          return Dismissible(
                            key: Key(UniqueKey().toString()),
                            onDismissed: (direction) {
                              if (direction == DismissDirection.endToStart) {
                                dbmanager.deleteProducts(item.id!);

                                ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                        content: Text("Product is removed"),
                                        duration: Duration(seconds: 1)));
                              } else {
                                dbmanager.deleteProducts(item.id!);
                                setState(() {});

                                ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                        content: Text("Product is removed"),
                                        duration: Duration(seconds: 1)));
                              }
                              setState(() {
                                prodctlist1!.removeAt(index);
                                FoodAppConstant.totalAmount =
                                    FoodAppConstant.totalAmount -
                                        double.parse(item.pprice!);
                                FoodAppConstant.itemcount--;

                                FoodAppConstant.foodAppCartItemCount--;
                                foodCartItemCount(
                                    FoodAppConstant.foodAppCartItemCount);
                              });
                            },
                            background: Container(
                              decoration: BoxDecoration(
                                color: Colors.red,
                                borderRadius: BorderRadius.circular(16),
                              ),
                              margin: EdgeInsets.only(bottom: 12),
                              padding: EdgeInsets.all(5.0),
                              child: Row(
                                children: <Widget>[
                                  Padding(
                                    padding: const EdgeInsets.only(left: 20.0),
                                    child: Icon(Icons.delete,
                                        color: Colors.white, size: 28),
                                  ),
                                ],
                              ),
                            ),
                            secondaryBackground: Container(
                              height: 100.0,
                              decoration: BoxDecoration(
                                color: Colors.red,
                                borderRadius: BorderRadius.circular(16),
                              ),
                              margin: EdgeInsets.only(bottom: 12),
                              padding: EdgeInsets.all(5.0),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: <Widget>[
                                  Padding(
                                    padding: const EdgeInsets.only(right: 20.0),
                                    child: Icon(Icons.delete,
                                        color: Colors.white, size: 28),
                                  ),
                                ],
                              ),
                            ),
                            child: Container(
                              margin: EdgeInsets.only(bottom: 12),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(16),
                                boxShadow: [
                                  BoxShadow(
                                    color:
                                        GroceryAppColors.tela.withOpacity(0.1),
                                    blurRadius: 10,
                                    offset: Offset(0, 4),
                                  ),
                                ],
                              ),
                              child: Stack(
                                children: <Widget>[
                                  Padding(
                                    padding: EdgeInsets.all(12),
                                    child: Row(
                                      children: <Widget>[
                                        // Product Image
                                        Container(
                                          width: 90,
                                          height: 100,
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(12),
                                            gradient: LinearGradient(
                                              colors: [
                                                const Color.fromARGB(255, 210, 62, 109)
                                                    .withOpacity(0.1),
                                                const Color.fromARGB(255, 222, 70, 138)
                                                    .withOpacity(0.1),
                                              ],
                                            ),
                                          ),
                                          child: ClipRRect(
                                            borderRadius:
                                                BorderRadius.circular(12),
                                            child: item.pimage != null
                                                ? Image.network(
                                                    FoodAppConstant
                                                            .Product_Imageurl +
                                                        item.pimage!,
                                                    fit: BoxFit.cover,
                                                  )
                                                : Image.asset(
                                                    'assets/images/logo.png',
                                                    fit: BoxFit.cover,
                                                  ),
                                          ),
                                        ),
                                        SizedBox(width: 12),
                                        // Product Details
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: <Widget>[
                                              // Product Name
                                              Text(
                                                item.pname == null
                                                    ? 'name'
                                                    : item.pname.toString(),
                                                maxLines: 2,
                                                overflow: TextOverflow.ellipsis,
                                                style: TextStyle(
                                                  fontSize: 15,
                                                  fontWeight: FontWeight.w600,
                                                  color: GroceryAppColors.black,
                                                ),
                                              ),
                                              SizedBox(height: 6),
                                              // Price
                                              Text(
                                                item.pprice == null
                                                    ? '100'
                                                    : '\u{20B9} ${double.parse(item.pprice ?? "").toStringAsFixed(2)}',
                                                style: TextStyle(
                                                  color: GroceryAppColors.tela,
                                                  fontWeight: FontWeight.bold,
                                                  fontSize: 16,
                                                ),
                                              ),
                                              SizedBox(height: 4),
                                              // Color
                                              if (item.pcolor!.length > 0)
                                                Text(
                                                  'COLOR ${item.pcolor}',
                                                  style: TextStyle(
                                                    color: Colors.grey[600],
                                                    fontSize: 12,
                                                  ),
                                                ),
                                              // Size
                                              if (item.psize!.length > 0)
                                                Text(
                                                  'Size ${item.psize}',
                                                  style: TextStyle(
                                                    color: Colors.grey[600],
                                                    fontSize: 12,
                                                  ),
                                                ),
                                              SizedBox(height: 8),
                                              // Quantity Controls
                                              Row(
                                                children: <Widget>[
                                                  InkWell(
                                                    onTap: () {
                                                      if (prodctlist1![index]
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
                                                          FoodAppConstant
                                                                  .totalAmount =
                                                              FoodAppConstant
                                                                      .totalAmount -
                                                                  price;
                                                          int? quantity =
                                                              item.pQuantity;
                                                          int totalquantity =
                                                              quantity! - 1;
                                                          double
                                                              incrementprice =
                                                              (price *
                                                                  totalquantity);
                                                          prodctlist1![index]
                                                                  .price =
                                                              incrementprice
                                                                  .toString();
                                                          prodctlist1![index]
                                                                  .quantity =
                                                              totalquantity;
                                                          dbmanager
                                                              .updateStudent(
                                                                  item);
                                                        });
                                                      }
                                                    },
                                                    child: Container(
                                                      padding:
                                                          EdgeInsets.all(4),
                                                      decoration: BoxDecoration(
                                                        color: GroceryAppColors
                                                            .tela
                                                            .withOpacity(0.1),
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(8),
                                                      ),
                                                      child: Icon(
                                                        Icons.remove,
                                                        size: 18,
                                                        color: GroceryAppColors
                                                            .tela,
                                                      ),
                                                    ),
                                                  ),
                                                  Container(
                                                    margin:
                                                        EdgeInsets.symmetric(
                                                            horizontal: 12),
                                                    padding:
                                                        EdgeInsets.symmetric(
                                                            horizontal: 12,
                                                            vertical: 4),
                                                    decoration: BoxDecoration(
                                                      color: Colors.grey[100],
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              8),
                                                    ),
                                                    child: Text(
                                                      item.pQuantity == null
                                                          ? '1'
                                                          : '${prodctlist1![index].quantity}',
                                                      style: TextStyle(
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        fontSize: 14,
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
                                                        FoodAppConstant
                                                                .totalAmount =
                                                            FoodAppConstant
                                                                    .totalAmount +
                                                                price;
                                                        int? quantity =
                                                            item.pQuantity;
                                                        if (quantity! <=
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
                                                        double? incrementprice =
                                                            (price *
                                                                totalquantity!);
                                                        prodctlist1![index]
                                                                .price =
                                                            incrementprice
                                                                .toString();
                                                        prodctlist1![index]
                                                                .quantity =
                                                            totalquantity!;
                                                        dbmanager.updateStudent(
                                                            item);
                                                      });
                                                    },
                                                    child: Container(
                                                      padding:
                                                          EdgeInsets.all(4),
                                                      decoration: BoxDecoration(
                                                        gradient:
                                                            LinearGradient(
                                                          colors: [
                                                            const Color.fromARGB(255, 220, 72, 139),
                                                            const Color.fromARGB(255, 255, 64, 124),
                                                          ],
                                                        ),
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(8),
                                                      ),
                                                      child: Icon(
                                                        Icons.add,
                                                        size: 18,
                                                        color: Colors.white,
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
                                  // Close Button
                                  Positioned(
                                    top: 8,
                                    right: 8,
                                    child: InkWell(
                                      onTap: () {
                                        dbmanager.deleteProducts(item.id!);
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(SnackBar(
                                                content:
                                                    Text("Product is removed"),
                                                duration:
                                                    Duration(seconds: 2)));
                                        setState(() {
                                          prodctlist1?.removeAt(index);
                                          FoodAppConstant.itemcount--;
                                          FoodAppConstant
                                              .totalAmount = FoodAppConstant
                                                  .totalAmount -
                                              double.parse(item.pprice ?? "");
                                          FoodAppConstant
                                              .foodAppCartItemCount--;
                                          foodCartItemCount(FoodAppConstant
                                              .foodAppCartItemCount);
                                        });
                                      },
                                      child: Container(
                                        width: 28,
                                        height: 28,
                                        decoration: BoxDecoration(
                                          color: Colors.red,
                                          shape: BoxShape.circle,
                                        ),
                                        child: Icon(
                                          Icons.close,
                                          color: Colors.white,
                                          size: 18,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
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

  Widget _buildEmptyWishlist() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: EdgeInsets.all(40),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  const Color.fromARGB(255, 240, 38, 118).withOpacity(0.2),
                  const Color.fromARGB(255, 218, 55, 106).withOpacity(0.2),
                ],
              ),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.favorite_border,
              size: 80,
              color: GroceryAppColors.tela,
            ),
          ),
          SizedBox(height: 24),
          Text(
            "Your Wishlist is Empty",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: GroceryAppColors.black,
            ),
          ),
          SizedBox(height: 8),
          Text(
            "Add products you love to your wishlist",
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[600],
            ),
          ),
        ],
      ),
    );
  }

  footer(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: GroceryAppColors.tela.withOpacity(0.15),
            blurRadius: 15,
            offset: Offset(0, -5),
          ),
        ],
      ),
      child: Column(
        children: <Widget>[
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Text(
                "Total",
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: GroceryAppColors.black,
                  fontSize: 16,
                ),
              ),
              Text(
                '\u{20B9} ${FoodAppConstant.totalAmount.toStringAsFixed(2)}',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: const Color.fromARGB(255, 228, 62, 92),
                  fontSize: 20,
                ),
              ),
            ],
          ),
          SizedBox(height: 16),
          Container(
            width: double.infinity,
            height: 50,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  const Color.fromARGB(255, 228, 91, 155),
                  const Color.fromARGB(255, 255, 64, 166),
                ],
              ),
              borderRadius: BorderRadius.circular(25),
              boxShadow: [
                BoxShadow(
                  color: GroceryAppColors.tela.withOpacity(0.3),
                  blurRadius: 10,
                  offset: Offset(0, 5),
                ),
              ],
            ),
            child: ElevatedButton(
              onPressed: () {
                if (FoodAppConstant.isLogin) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => ShowAddress("0")),
                  );
                } else {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => SignInPage()),
                  );
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.transparent,
                shadowColor: Colors.transparent,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(25),
                ),
              ),
              child: Text(
                "Check Out",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 0.5,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  createHeader() {
    return Container(
      alignment: Alignment.topLeft,
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            GroceryAppColors.tela.withOpacity(0.1),
            Colors.white,
          ],
        ),
      ),
      child: Row(
        children: [
          Icon(
            Icons.favorite,
            color: GroceryAppColors.tela,
            size: 28,
          ),
          SizedBox(width: 12),
          Text(
            "MY WISHLIST",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: GroceryAppColors.black,
              letterSpacing: 1.2,
            ),
          ),
        ],
      ),
    );
  }

  createSubTitle() {
    return Container(
      alignment: Alignment.topLeft,
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      child: Text(
        'Total (${FoodAppConstant.itemcount}) Items',
        style: TextStyle(
          fontSize: 14,
          color: Colors.grey[600],
          fontWeight: FontWeight.w500,
        ),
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
      FoodAppConstant.totalAmount = double.parse(totalamount);
    });
    return FoodAppConstant.totalAmount.toStringAsFixed(2).toString();
  }
}
