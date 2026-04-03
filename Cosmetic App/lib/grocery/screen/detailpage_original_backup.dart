import 'package:cached_network_image/cached_network_image.dart';
// import 'package:carousel_slider/carousel_slider.dart' as carousel;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:html/parser.dart';
import 'package:royalmart/grocery/Auth/signin.dart';
import 'package:royalmart/grocery/BottomNavigation/wishlist.dart';
import 'package:royalmart/grocery/General/AppConstant.dart';
import 'package:royalmart/grocery/dbhelper/CarrtDbhelper.dart';
import 'package:royalmart/grocery/dbhelper/database_helper.dart';
import 'package:royalmart/grocery/dbhelper/wishlistdart.dart';
import 'package:royalmart/grocery/model/Gallerymodel.dart';
import 'package:royalmart/grocery/model/GroupProducts.dart';
import 'package:royalmart/grocery/model/Varient.dart';
import 'package:royalmart/grocery/model/productmodel.dart';
import 'package:royalmart/grocery/screen/Zoomimage.dart';
import 'package:royalmart/grocery/screen/detailpage.dart';
import 'package:royalmart/grocery/screen/secondtabview.dart';
import 'package:share_plus/share_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProductDetails1 extends StatefulWidget {
  final String id;
  const ProductDetails1(this.id) : super();

  @override
  _ProductDetailsState createState() => _ProductDetailsState();
}

class _ProductDetailsState extends State<ProductDetails1> {
  List<PVariant> pvarlist = [];
  String name = "";
  String textval = "Select varient";
  String sharableProductName = "";
  String sharableProductId = "";
  _displayDialog(BuildContext context, int position) async {
    return showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            scrollable: true,
            title: Text('Select Variant'),
            content: Container(
              width: double.maxFinite,
              height: pvarlist.length * 50.0,
              child: ListView.builder(
                  scrollDirection: Axis.vertical,
                  itemCount: pvarlist.length == null ? 0 : pvarlist.length,
                  itemBuilder: (BuildContext context, int index) {
                    return Container(
                      width: pvarlist[index] != 0 ? 130.0 : 230.0,
                      color: Colors.white,
                      margin: EdgeInsets.only(right: 10),
                      child: InkWell(
                        onTap: () {
                          setState(() {
                            total = int.parse(pvarlist[index].price ?? "");
                            String mrp_price = calDiscount(
                                pvarlist[index].price ?? "",
                                pvarlist[index].discount ?? "");
                            totalmrp = double.parse(mrp_price);
                            textval = pvarlist[index].variant ?? "";
                            name = pvarlist[index].variant ?? "";
                            // imgList1[position].

                            Navigator.pop(context);
                          });
                        },
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Padding(
                              padding: EdgeInsets.only(left: 10, right: 10),
                              child: Text(
                                pvarlist[index].variant.toString(),
                                overflow: TextOverflow.ellipsis,
                                maxLines: 2,
                                style: TextStyle(
                                  fontSize: 15,
                                  color: GroceryAppColors.black,
                                ),
                              ),
                            ),
                            Divider(
                              color: GroceryAppColors.black,
                            ),
                          ],
                        ),
                      ),
                    );
                  }),
            ),
            actions: <Widget>[
              new TextButton(
                child: new Text('CANCEL'),
                onPressed: () {
                  Navigator.of(context).pop();
                },
              )
            ],
          );
        });
  }

  int? _current = 0;
  bool? flag = true;
  bool? wishflag = true;
  int? wishid;
  String? url;
  List<Products> products1 = [];
  List<String> catid = <String>[];

  final List<String> imgList1 = [
    'https://images.unsplash.com/photo-1520342868574-5fa3804e551c?ixlib=rb-0.3.5&ixid=eyJhcHBfaWQiOjEyMDd9&s=6ff92caffcdd63681a35134a6770ed3b&auto=format&fit=crop&w=1951&q=80',
  ];
  List<GroupProducts>? group = [];

  List<T> map<T>(List list, Function handler) {
    List<T> result = [];
    for (var i = 0; i < list.length; i++) {
      result.add(handler(i, list[i]));
    }
    return result;
  }

  int _count = 1;
  String? _dropDownValue, groupname = "";
  String? _dropDownValue1;
  int? total;
  int? actualprice = 200;
  double? mrp, totalmrp;
  double? sgst1, cgst1, dicountValue, admindiscountprice;
  List<String>? size;
  List<String>? color;

  List<Gallery> galiryImage1 = [];
  List<Products> productdetails = [];
  ProductsCart? products;
  Products? prod;
  final DbProductManager dbmanager = new DbProductManager();

//  DatabaseHelper helper = DatabaseHelper();
//  Note note ;

  void gatinfoCount() async {
    SharedPreferences pref = await SharedPreferences.getInstance();

    int? Count = pref.getInt("itemCount");
    bool? ligin = pref.getBool("isLogin");

    setState(() {
      GroceryAppConstant.isLogin = ligin!;

      if (Count == null) {
        GroceryAppConstant.groceryAppCartItemCount = 0;
      } else {
        GroceryAppConstant.groceryAppCartItemCount = Count;
      }
//      print(Constant.carditemCount.toString()+"itemCount");
    });
  }

  String? id;
  @override
  void initState() {
    super.initState();

    gatinfoCount();
    productdetail(widget.id).then((usersFromServe) {
      setState(() {
        productdetails = usersFromServe!;
        if (productdetails.length > 0) {
          setState(() {
            url = productdetails[0].img;
            id = productdetails[0].productIs;
            actualprice = int.parse(productdetails[0].buyPrice ?? "");
            total = actualprice;

            String mrp_price = calDiscount(productdetails[0].buyPrice ?? "",
                productdetails[0].discount ?? "");
            totalmrp = double.parse(mrp_price);

            String adiscount = calDiscount(
                productdetails[0].buyPrice ?? "", productdetails[0].msrp ?? "");
            admindiscountprice =
                (double.parse(productdetails[0].buyPrice ?? "") -
                    double.parse(adiscount));
            dicountValue =
                double.parse(productdetails[0].buyPrice ?? "") - totalmrp!;
            String gst_sgst =
                calGst(totalmrp.toString(), productdetails[0].sgst ?? "");
            String gst_cgst =
                calGst(totalmrp.toString(), productdetails[0].cgst ?? "");
            color = productdetails[0].productColor!.split(',');
            size = productdetails[0].productScale!.split(',');

            sgst1 = double.parse(gst_sgst);
            cgst1 = double.parse(gst_cgst);
            print(productdetails[0].productLine! + "product id");
            catid = productdetails[0].productLine!.split(',');
            DatabaseHelper.getProductsByCategory(
                    catid.length > 0 ? catid[0] : "0", "10")
                .then((usersFromServe) {
              setState(() {
                products1 = usersFromServe!;
              });
            });

            GroupPro(productdetails[0].productIs ?? "").then((usersFromServe) {
              setState(() {
                group = usersFromServe!.cast<GroupProducts>();
                group != null ? groupname = group![0].name : groupname = "";
              });
            });

            dbmanager1.getProductList3().then((usersFromServe) {
              setState(() {
                prodctlist1 = usersFromServe;
                for (var i = 0; i < prodctlist1!.length; i++) {
                  if (prodctlist1![i].pid == id) {
                    wishflag = false;
                    wishid = prodctlist1![i].id;
                    break;
                  }
                }
              });
            });
          });
        }
      });
    });
    DatabaseHelper.getImage(widget.id).then((usersFromServe) {
      setState(() {
        galiryImage1 = usersFromServe!;
        imgList1.clear();
        for (var i = 0; i < galiryImage1.length; i++) {
          imgList1.add(galiryImage1[i].img!);
        }
      });
    });

    getPvarient(widget.id).then((usersFromServe) {
      setState(() {
        pvarlist = usersFromServe!;
      });
    });
  }

  bool showdis = false;

  static List<WishlistsCart>? prodctlist1;
  shareProduct(String url, String title, String price) async {
    Share.share("Hi, Order Best Products From " +
        GroceryAppConstant.appname +
        " app. Click on this link  $price");
    // await Share.("my text title", "${price}", "text/plain");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: const Color(0xFFF1F8E9),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF4CAF50), Color(0xFF2E7D32)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        title: const Text(
          "Product Details",
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
        leading: Padding(
            padding: const EdgeInsets.only(left: 8.0),
            child: Container(
              margin: const EdgeInsets.all(8),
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
                child: const Icon(
                  Icons.arrow_back,
                  size: 22,
                  color: Colors.white,
                ),
              ),
            )),
        actions: <Widget>[
          Container(
            margin: const EdgeInsets.only(right: 16, top: 8, bottom: 8),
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
              child: Container(
                padding: const EdgeInsets.all(8),
                child: Stack(
                  children: <Widget>[
                    const Icon(
                      Icons.shopping_cart_outlined,
                      color: Colors.white,
                      size: 24,
                    ),
                    if (GroceryAppConstant.groceryAppCartItemCount > 0)
                      Positioned(
                        right: 0,
                        top: 0,
                        child: Container(
                          padding: const EdgeInsets.all(4),
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.red,
                          ),
                          child: Text(
                            '${GroceryAppConstant.groceryAppCartItemCount}',
                            style: const TextStyle(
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
          ),
        ],
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFF1F8E9), Color(0xFFE8F5E8)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
            top: false,
            left: false,
            right: false,
            child: CustomScrollView(slivers: <Widget>[
              SliverList(
                // Use a delegate to build items as they're scrolled on screen.
                delegate: SliverChildBuilderDelegate(
                  // The builder function returns a ListTile with a title that
                  // displays the index of the current item.
                  (context, index) => Container(
                    margin: const EdgeInsets.symmetric(horizontal: 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        const SizedBox(height: 20),
                        // Modern Product Image Container
                        imgList1 != null
                            ? imgList1.length > 0
                                ? Container(
                                    height: 300,
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(20),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.green.withOpacity(0.1),
                                          spreadRadius: 3,
                                          blurRadius: 15,
                                          offset: const Offset(0, 5),
                                        ),
                                      ],
                                    ),
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(20),
                                      child: PageView.builder(
                                          itemCount: imgList1.length,
                                          itemBuilder: (ctx, index) {
                                            return InkWell(
                                              onTap: () {
                                                Navigator.push(
                                                  context,
                                                  MaterialPageRoute(
                                                      builder: (context) =>
                                                          ZoomImage(imgList1)),
                                                );
                                              },
                                              child: Container(
                                                padding: const EdgeInsets.all(8),
                                                child: ClipRRect(
                                                  borderRadius: const BorderRadius.all(
                                                      Radius.circular(15)),
                                                  child: CachedNetworkImage(
                                                    fit: BoxFit.cover,
                                                    imageUrl: GroceryAppConstant
                                                            .Product_Imageurl2 +
                                                        imgList1[index],
                                                    placeholder: (context, url) =>
                                                        const Center(
                                                      child: CircularProgressIndicator(
                                                        color: Color(0xFF4CAF50),
                                                      ),
                                                    ),
                                                    errorWidget: (context, url, error) =>
                                                        Container(
                                                      decoration: BoxDecoration(
                                                        color: Colors.grey[200],
                                                        borderRadius: BorderRadius.circular(15),
                                                      ),
                                                      child: const Icon(
                                                        Icons.image_not_supported,
                                                        color: Colors.grey,
                                                        size: 50,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            );
                                          }),
                                    ))
                                : const SizedBox.shrink()
                            : const SizedBox.shrink(),
                        
                        // Modern Image Indicators
                        if (imgList1 != null && imgList1.length > 1)
                          Container(
                            margin: const EdgeInsets.only(top: 15),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: map<Widget>(imgList1, (index, url) {
                                return Container(
                                  width: 8.0,
                                  height: 8.0,
                                  margin: const EdgeInsets.symmetric(horizontal: 4.0),
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: _current == index 
                                        ? const Color(0xFF4CAF50) 
                                        : Colors.grey[300],
                                  ),
                                );
                              }),
                            ),
                          ),
                        
                        const SizedBox(height: 20),
                        
                        // Modern Product Information Card
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.green.withOpacity(0.1),
                                spreadRadius: 3,
                                blurRadius: 15,
                                offset: const Offset(0, 5),
                              ),
                            ],
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(20),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Product Name
                                Text(
                                  name,
                                  style: const TextStyle(
                                    color: Color(0xFF2E7D32),
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 10),
                                
                                // Price Section
                                Row(
                                  children: [
                                    if (total != null && total != "0")
                                      Text(
                                        '\u{20B9}$total',
                                        style: const TextStyle(
                                          fontWeight: FontWeight.w500,
                                          color: Colors.grey,
                                          decoration: TextDecoration.lineThrough,
                                          fontSize: 16,
                                        ),
                                      ),
                                    if (total != null && total != "0")
                                      const SizedBox(width: 10),
                                    Text(
                                      '\u{20B9}${(totalmrp! * _count).toStringAsFixed(GroceryAppConstant.val)}',
                                      style: const TextStyle(
                                        color: Color(0xFF4CAF50),
                                        fontWeight: FontWeight.bold,
                                        fontSize: 18,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                        
                        const SizedBox(height: 20),
                      FutureBuilder(
                          future: productdetail(widget.id),
                          builder: (context, snapshot) {
                            if (snapshot.hasData) {
                              return ListView.builder(
                                itemCount: snapshot.data!.length == null
                                    ? 0
                                    : snapshot.data!.length,
                                shrinkWrap: true,
                                primary: false,
                                scrollDirection: Axis.vertical,
                                itemBuilder: (BuildContext context, int index) {
                                  Products item = snapshot.data![index];
                                  return Container(
                                    child: Column(
                                      children: <Widget>[
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          children: map<Widget>(imgList1,
                                              (index, url) {
                                            return Container(
                                              width: 25.0,
                                              height: 0.0,
                                              child: Container(),
                                              margin: EdgeInsets.symmetric(
                                                  horizontal: 4.0,
                                                  vertical: 7.0),
//                                decoration: BoxDecoration(
//                                  shape: BoxShape.rectangle,
//                                  color: _current == index ? Colors.orange : Colors.grey,
//                                ),
                                            );
                                          }),
                                        ),

//                          productName1(),

                                        Container(
//                        height: 90,

                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(15),
                                          ),

                                          margin: EdgeInsets.only(
                                              left: 10, right: 20),
                                          padding: EdgeInsets.all(10),
                                          child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: <Widget>[
                                                // item.productColor.length<2?Container():  Container(
                                                //   width: 60,
                                                //   height: 25,
                                                //   decoration:BoxDecoration(
                                                //
                                                //     borderRadius: BorderRadius.circular(15),
                                                //     color: Colors.red,
                                                //   ),
                                                //   child: Text(""),
                                                // ) ,

                                                item.productColor!.length < 2
                                                    ? Container()
                                                    : Container(
                                                        width: 120,
                                                        child: Padding(
                                                          padding:
                                                              EdgeInsets.all(5),
                                                          child: DropdownButton(
                                                            elevation: 0,
                                                            hint: _dropDownValue ==
                                                                    null
                                                                ? Text(
                                                                    'Select color')
                                                                : Text(
                                                                    _dropDownValue!,
                                                                    style: TextStyle(
                                                                        color: Colors
                                                                            .blue),
                                                                  ),
                                                            isExpanded: true,
                                                            iconSize: 30.0,
                                                            style: TextStyle(
                                                                color: Colors
                                                                    .blue),
                                                            items: color!.map(
                                                              (val) {
                                                                return DropdownMenuItem<
                                                                    String>(
                                                                  value: val,
                                                                  child:
                                                                      Text(val),
                                                                );
                                                              },
                                                            ).toList(),
                                                            onChanged: (val) {
                                                              setState(
                                                                () {
                                                                  _dropDownValue =
                                                                      val;
                                                                },
                                                              );
                                                            },
                                                          ),
                                                        ),
                                                      ),
                                                SizedBox(
                                                  width: 20,
                                                ),
                                                Expanded(
                                                  child: item.productScale!
                                                              .length <
                                                          2
                                                      ? Container()
                                                      : Container(
                                                          width: 120,
                                                          child: DropdownButton(
                                                            hint: _dropDownValue1 ==
                                                                    null
                                                                ? Text(
                                                                    'Select Size')
                                                                : Text(
                                                                    _dropDownValue1!,
                                                                    style: TextStyle(
                                                                        color: Colors
                                                                            .blue),
                                                                  ),
                                                            isExpanded: true,
                                                            iconSize: 30.0,
                                                            style: TextStyle(
                                                                color: Colors
                                                                    .blue),
                                                            items: size!.map(
                                                              (val) {
                                                                return DropdownMenuItem<
                                                                    String>(
                                                                  value: val,
                                                                  child:
                                                                      Text(val),
                                                                );
                                                              },
                                                            ).toList(),
                                                            onChanged: (val) {
                                                              setState(
                                                                () {
                                                                  _dropDownValue1 =
                                                                      val;
                                                                },
                                                              );
                                                            },
                                                          ),
                                                        ),
                                                )
                                              ]),
                                        ),

                                        // SizedBox(height: 15,),

                                        Container(
                                          margin: EdgeInsets.only(
                                              left: 0.0, right: 30),
                                          child: Row(children: <Widget>[
                                            SizedBox(
                                              width: 0.0,
                                              height: 10.0,
                                            ),
                                            Column(
                                              children: <Widget>[
                                                Row(
                                                  children: <Widget>[
                                                    Container(
                                                        margin: EdgeInsets.only(
                                                            left: 15),
                                                        height: 33,
                                                        width: 40,
                                                        child: Material(
                                                          color:
                                                              GroceryAppColors
                                                                  .tela,
                                                          elevation: 0.0,
                                                          shape:
                                                              RoundedRectangleBorder(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .all(
                                                              Radius.circular(
                                                                  2),
                                                            ),
                                                          ),
                                                          clipBehavior:
                                                              Clip.antiAlias,
                                                          child: InkWell(
                                                              onTap: () {
                                                                if (_count !=
                                                                    1) {
                                                                  setState(() {
                                                                    _count--;
//                                                        totalmrp=mrp * _count;
                                                                  });
                                                                }
                                                              },
                                                              child: Padding(
                                                                padding:
                                                                    EdgeInsets
                                                                        .only(
                                                                  top: 10.0,
                                                                ),
                                                                child: Icon(
                                                                  Icons
                                                                      .maximize,
                                                                  size: 30,
                                                                  color: Colors
                                                                      .white,
                                                                ),
                                                              )),
                                                        )),
                                                    Padding(
                                                      padding: EdgeInsets.only(
                                                          top: 0.0,
                                                          left: 10.0,
                                                          right: 8.0),
                                                      child: Center(
                                                        child: Text('$_count',
                                                            style: TextStyle(
                                                                color: Colors
                                                                    .black,
                                                                fontSize: 19,
                                                                fontFamily:
                                                                    'Roboto',
                                                                fontWeight:
                                                                    FontWeight
                                                                        .bold)),
                                                      ),
                                                    ),
                                                    Container(
                                                        margin: EdgeInsets.only(
                                                            left: 3.0),
                                                        height: 33,
                                                        width: 40,
                                                        child: Material(
                                                          color:
                                                              GroceryAppColors
                                                                  .tela,
                                                          elevation: 0.0,
                                                          shape:
                                                              RoundedRectangleBorder(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .all(
                                                              Radius.circular(
                                                                  2),
                                                            ),
                                                          ),
                                                          clipBehavior:
                                                              Clip.antiAlias,
                                                          child: InkWell(
                                                            onTap: () {
                                                              if (_count <=
                                                                  int.parse(item
                                                                      .quantityInStock!)) {
                                                                print(item
                                                                    .quantityInStock);
                                                                setState(() {
                                                                  print(_count);
                                                                  _count++;
//                                                     totalmrp=mrp * _count;
                                                                });
                                                              } else {
                                                                ScaffoldMessenger.of(
                                                                        context)
                                                                    .showSnackBar(SnackBar(
                                                                        content:
                                                                            Text(
                                                                                " Products  is not avaliable "),
                                                                        duration:
                                                                            Duration(seconds: 1)));
                                                              }
                                                            },
                                                            child: Icon(
                                                              Icons.add,
                                                              size: 30,
                                                              color:
                                                                  Colors.white,
                                                            ),
                                                          ),
                                                        )),
                                                  ],
                                                )
                                              ],
                                            ),
                                            Column(
                                              children: <Widget>[
                                                Row(
                                                  children: <Widget>[
                                                    SizedBox(width: 10),
                                                    Container(
                                                        margin: EdgeInsets.only(
                                                            left: 3.0),
                                                        height: 35,
                                                        child: Material(
                                                          color:
                                                              GroceryAppColors
                                                                  .tela,
                                                          elevation: 0.0,
                                                          shape:
                                                              RoundedRectangleBorder(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .all(
                                                              Radius.circular(
                                                                  5),
                                                            ),
                                                          ),
                                                          clipBehavior:
                                                              Clip.antiAlias,
                                                          child: InkWell(
                                                            onTap: () {
                                                              if (GroceryAppConstant
                                                                  .isLogin) {
//
                                                                if (item.productColor!
                                                                            .length >
                                                                        0 &&
                                                                    item.productScale!
                                                                            .length >
                                                                        0) {
                                                                  if (_dropDownValue !=
                                                                          null &&
                                                                      _dropDownValue1 !=
                                                                          null) {
                                                                    if (int.parse(item.quantityInStock ??
                                                                            "") >
                                                                        0) {
                                                                      _addToproducts(
                                                                          context);
                                                                      GroceryAppConstant
                                                                          .groceryAppCartItemCount++;
                                                                      groceryCartItemCount(
                                                                          GroceryAppConstant
                                                                              .groceryAppCartItemCount);
                                                                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                                                                          content: Text(
                                                                              " Products  is added to cart "),
                                                                          duration:
                                                                              Duration(seconds: 1)));
                                                                      setState(
                                                                          () {
                                                                        GroceryAppConstant
                                                                            .itemcount++;

//                                                  print( Constant.totalAmount);
                                                                      });
                                                                    } else {
                                                                      showLongToast(
                                                                          "Product is out of stock");
                                                                    }
                                                                  } else {
                                                                    showLongToast(
                                                                        "Please select coor and size");
                                                                  }
                                                                } else if (item
                                                                        .productColor!
                                                                        .length >
                                                                    2) {
                                                                  if (_dropDownValue !=
                                                                      null) {
                                                                    if (int.parse(item.quantityInStock ??
                                                                            "") >
                                                                        0) {
                                                                      _addToproducts(
                                                                          context);
                                                                      GroceryAppConstant
                                                                          .groceryAppCartItemCount++;
                                                                      groceryCartItemCount(
                                                                          GroceryAppConstant
                                                                              .groceryAppCartItemCount);
                                                                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                                                                          content: Text(
                                                                              " Products  is added to cart "),
                                                                          duration:
                                                                              Duration(seconds: 1)));
                                                                      setState(
                                                                          () {
                                                                        GroceryAppConstant
                                                                            .itemcount++;

//                                                  print( Constant.totalAmount);
                                                                      });
                                                                    } else {
                                                                      showLongToast(
                                                                          "Product is out of stock");
                                                                    }
                                                                  } else {
                                                                    showLongToast(
                                                                        "Please select color");
                                                                  }
                                                                } else if (item
                                                                        .productScale!
                                                                        .length >
                                                                    2) {
                                                                  if (_dropDownValue1 !=
                                                                      null) {
                                                                    if (int.parse(item.quantityInStock ??
                                                                            "") >
                                                                        0) {
                                                                      _addToproducts(
                                                                          context);
                                                                      GroceryAppConstant
                                                                          .groceryAppCartItemCount++;
                                                                      groceryCartItemCount(
                                                                          GroceryAppConstant
                                                                              .groceryAppCartItemCount);
                                                                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                                                                          content: Text(
                                                                              " Products  is added to cart "),
                                                                          duration:
                                                                              Duration(seconds: 1)));
                                                                      setState(
                                                                          () {
                                                                        GroceryAppConstant
                                                                            .itemcount++;

//                                                  print( Constant.totalAmount);
                                                                      });
                                                                    } else {
                                                                      showLongToast(
                                                                          "Product is out of stock");
                                                                    }
                                                                  } else {
                                                                    showLongToast(
                                                                        "Please select size");
                                                                  }
                                                                } else {
                                                                  if (int.parse(
                                                                          item.quantityInStock ??
                                                                              "") >
                                                                      0) {
                                                                    _addToproducts(
                                                                        context);
                                                                    GroceryAppConstant
                                                                        .groceryAppCartItemCount++;
                                                                    groceryCartItemCount(
                                                                        GroceryAppConstant
                                                                            .groceryAppCartItemCount);
                                                                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                                                                        content:
                                                                            Text(
                                                                                " Products  is added to cart "),
                                                                        duration:
                                                                            Duration(seconds: 1)));
                                                                    setState(
                                                                        () {
                                                                      GroceryAppConstant
                                                                          .itemcount++;

//                                                  print( Constant.totalAmount);
                                                                    });
                                                                  } else {
                                                                    showLongToast(
                                                                        "Product is out of stock");
                                                                  }
                                                                }
                                                              } else {
                                                                Navigator.push(
                                                                  context,
                                                                  MaterialPageRoute(
                                                                      builder:
                                                                          (context) =>
                                                                              SignInPage()),
                                                                );
                                                              }
                                                            },
                                                            child: Padding(
                                                                padding: EdgeInsets
                                                                    .only(
                                                                        left: 8,
                                                                        top: 5,
                                                                        bottom:
                                                                            5,
                                                                        right:
                                                                            8),
                                                                child: Center(
                                                                  child: Text(
                                                                    "Add to Bag",
                                                                    style: TextStyle(
                                                                        color: GroceryAppColors
                                                                            .white),
                                                                  ),
                                                                )),
                                                          ),
                                                        )),
                                                    wishflag!
                                                        ? InkWell(
                                                            onTap: () {
                                                              if (GroceryAppConstant
                                                                  .isLogin) {
                                                                _addToproducts1(
                                                                    context);

                                                                showLongToast(
                                                                    " Products  is added to wishlist ");

                                                                setState(() {
                                                                  wishflag =
                                                                      false;
                                                                  GroceryAppConstant
                                                                      .wishlist++;
                                                                  _countList(
                                                                      GroceryAppConstant
                                                                          .wishlist);

//                                                  print( Constant.totalAmount);
                                                                });
                                                              } else {
                                                                Navigator.push(
                                                                  context,
                                                                  MaterialPageRoute(
                                                                      builder:
                                                                          (context) =>
                                                                              SignInPage()),
                                                                );
                                                              }
                                                            },
                                                            child: Container(
                                                              margin: EdgeInsets
                                                                  .only(
                                                                      left:
                                                                          3.0),
                                                              height: 33,
                                                              width: 45,
                                                              child: Icon(
                                                                  Icons
                                                                      .favorite_border,
                                                                  size: 30,
                                                                  color:
                                                                      GroceryAppColors
                                                                          .pink),
                                                            ),
                                                          )
                                                        : InkWell(
                                                            onTap: () {
                                                              setState(() {
                                                                dbmanager1
                                                                    .deleteProducts(
                                                                        wishid!);
                                                                wishflag = true;
                                                              });
                                                            },
                                                            child: Container(
                                                              margin: EdgeInsets
                                                                  .only(
                                                                      left:
                                                                          3.0),
                                                              height: 33,
                                                              width: 45,
                                                              child: Icon(
                                                                  Icons
                                                                      .favorite,
                                                                  size: 30,
                                                                  color:
                                                                      GroceryAppColors
                                                                          .pink),
                                                            ),
                                                          ),
                                                    IconButton(
                                                      onPressed: () {
                                                        setState(() {
                                                          sharableProductName =
                                                              name.replaceAll(
                                                                  " ", "-");
                                                          sharableProductName =
                                                              sharableProductName
                                                                  .replaceAll(
                                                                      "(", "");
                                                          sharableProductName =
                                                              sharableProductName
                                                                  .replaceAll(
                                                                      ")", "");
                                                          sharableProductId =
                                                              item.productIs
                                                                  .toString();
                                                        });
                                                        shareProduct(
                                                            GroceryAppConstant
                                                                    .Product_Imageurl +
                                                                item.img!,
                                                            item.productName ??
                                                                "",
                                                            GroceryAppConstant
                                                                    .base_url +
                                                                "${sharableProductName}_" +
                                                                sharableProductId);
                                                      },
                                                      icon: Icon(Icons.share),
                                                    ),
                                                  ],
                                                )
                                              ],
                                            ),
                                          ]),
                                        ),

                                        pvarlist.length > 0
                                            ? Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.start,
                                                children: <Widget>[
                                                  Padding(
                                                    padding:
                                                        const EdgeInsets.only(
                                                            left: 16.0,
                                                            top: 18.0),
                                                    child: new Text(
                                                      ' Variant:',
                                                      style: new TextStyle(
                                                        color: Colors.black,
                                                        fontSize: 16.0,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                      ),
                                                    ),
                                                  ),
                                                  Padding(
                                                      padding:
                                                          const EdgeInsets.only(
                                                              left: 16.0,
                                                              top: 8.0),
                                                      child: InkWell(
                                                        onTap: () {
                                                          _displayDialog(
                                                              context, index);
                                                          // _showSelectionDialog(context);
                                                        },
                                                        child: Container(
                                                          // width: MediaQuery.of(context).size.width/1.5,
                                                          padding:
                                                              const EdgeInsets
                                                                  .only(
                                                            left: 10.0,
                                                            top: 0.0,
                                                            right: 10.0,
                                                          ),
                                                          margin:
                                                              const EdgeInsets
                                                                  .only(
                                                            top: 5.0,
                                                          ),

                                                          child: Center(
                                                              child: Row(
                                                            mainAxisAlignment:
                                                                MainAxisAlignment
                                                                    .end,
                                                            children: [
                                                              Padding(
                                                                padding: EdgeInsets
                                                                    .only(
                                                                        left:
                                                                            10,
                                                                        right:
                                                                            10),
                                                                child: Text(
                                                                  textval.length >
                                                                          20
                                                                      ? textval.substring(
                                                                              0,
                                                                              20) +
                                                                          ".."
                                                                      : textval,

                                                                  overflow:
                                                                      TextOverflow
                                                                          .fade,
                                                                  // maxLines: 2,
                                                                  style:
                                                                      TextStyle(
                                                                    fontSize:
                                                                        15,
                                                                    color: GroceryAppColors
                                                                        .black,
                                                                  ),
                                                                ),
                                                              ),
                                                              Padding(
                                                                  padding: EdgeInsets
                                                                      .only(
                                                                          left:
                                                                              0),
                                                                  child: Icon(
                                                                    Icons
                                                                        .expand_more,
                                                                    color: Colors
                                                                        .black,
                                                                    size: 30,
                                                                  ))
                                                            ],
                                                          )),

                                                          decoration: BoxDecoration(
                                                              border: Border.all(
                                                                  color: Colors
                                                                      .black)),
                                                        ),
                                                      )),

                                                  /*Container(
                                 color: AppColors.black,
                                   margin:EdgeInsets.only(left: 10,top: 10,right: 10) ,
                                   height: 45,
                                   child: Padding(
                                     padding: EdgeInsets.only(left: 0,top: 0,right: 0),
                                     child: TextField(
                                         minLines: 1,
                                         maxLines: 3,
                                         decoration: InputDecoration(
                                           prefixIcon: Icon(Icons.expand_more),
                                             hintText: "Select varient",
                                             border: OutlineInputBorder()
                                         )),))*/
                                                ],
                                              )
                                            : Row(),

                                        SizedBox(
                                          height: 20,
                                        ),

                                        Row(
                                          children: <Widget>[
                                            Padding(
                                              padding: const EdgeInsets.only(
                                                  left: 16.0, top: 8.0),
                                              child: new Text(
                                                'Product Details:',
                                                style: new TextStyle(
                                                  color: Colors.black54,
                                                  fontSize: 16.0,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                            ),
                                            InkWell(
                                              onTap: () {
                                                if (showdis) {
                                                  setState(() {
                                                    showdis = false;
                                                  });
                                                } else {
                                                  setState(() {
                                                    showdis = true;
                                                  });
                                                }
                                              },
                                              child: Padding(
                                                  padding: EdgeInsets.only(
                                                      left: 16.0, top: 8.0),
                                                  child: Icon(
                                                      showdis
                                                          ? Icons
                                                              .keyboard_arrow_up
                                                          : Icons
                                                              .keyboard_arrow_down,

//                                        Icons.keyboard_arrow_down,
                                                      size: 30,
                                                      color: GroceryAppColors
                                                          .black)),
                                            )
                                          ],
                                        ),
                                        SizedBox(
                                          height: 10,
                                        ),
                                        showdis
                                            ? Column(
                                                children: <Widget>[
                                                  // discription("Warranty: ",item.warrantys),

                                                  Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment.start,
                                                    children: <Widget>[
                                                      Padding(
                                                        padding:
                                                            const EdgeInsets
                                                                .only(
                                                                left: 16.0,
                                                                top: 8.0),
                                                        child: Text(
                                                          "Return: ",
                                                          overflow:
                                                              TextOverflow.fade,
                                                          style: new TextStyle(
                                                            color: Colors.black,
                                                            fontSize: 15.0,
                                                            fontWeight:
                                                                FontWeight.bold,
                                                          ),
                                                        ),
                                                      ),
                                                      Padding(
                                                        padding:
                                                            const EdgeInsets
                                                                .only(
                                                                left: 16.0,
                                                                top: 8.0),
                                                        child: Text(
                                                          item.returns == "0"
                                                              ? "No"
                                                              : item.returns! +
                                                                  "day",
                                                          overflow:
                                                              TextOverflow.fade,
                                                          style: new TextStyle(
                                                            color: Colors.black,
                                                            fontSize: 14.0,
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
//                             discription("Return: ",widget.plist.returns),
//                                                 discription("Brand: ",item.productVendor),
                                                  Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment.start,
                                                    children: <Widget>[
                                                      Padding(
                                                        padding:
                                                            const EdgeInsets
                                                                .only(
                                                                left: 16.0,
                                                                top: 8.0),
                                                        child: Text(
                                                          "Cancel: ",
                                                          overflow:
                                                              TextOverflow.fade,
                                                          style: new TextStyle(
                                                            color: Colors.black,
                                                            fontSize: 15.0,
                                                            fontWeight:
                                                                FontWeight.bold,
                                                          ),
                                                        ),
                                                      ),
                                                      Padding(
                                                        padding:
                                                            const EdgeInsets
                                                                .only(
                                                                left: 16.0,
                                                                top: 8.0),
                                                        child: Text(
                                                          item.cancels == "0"
                                                              ? "No"
                                                              : item.cancels! +
                                                                  "day",
                                                          overflow:
                                                              TextOverflow.fade,
                                                          style: new TextStyle(
                                                            color: Colors.black,
                                                            fontSize: 14.0,
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                  discription1(item
                                                      .productDescription
                                                      .toString()),
                                                ],
                                              )
                                            : Container(),
                                      ],
                                    ),
                                  );
                                },
                              );
                            } else {
                              return Center(child: CircularProgressIndicator());
                            }
                          }),
                      group != null
                          ? Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                group != null
                                    ? Padding(
                                        padding: EdgeInsets.only(
                                            left: 10.0, top: 8.0),
                                        child: Text(
                                          groupname ?? "",
                                          style: new TextStyle(
                                            color: Colors.black,
                                            fontSize: 16.0,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      )
                                    : Row(),
                                Container(
                                  margin: EdgeInsets.symmetric(vertical: 8.0),
                                  height: 78.0,
                                  child: group != null
                                      ? ListView.builder(
                                          scrollDirection: Axis.horizontal,
                                          itemCount: group!.length,
                                          itemBuilder: (BuildContext context,
                                              int index) {
                                            return group![index].img!.length > 2
                                                ? Container(
                                                    width: 70.0,
                                                    child: Card(
                                                      shape:
                                                          RoundedRectangleBorder(
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(10.0),
                                                      ),
                                                      clipBehavior:
                                                          Clip.antiAlias,
                                                      child: InkWell(
                                                        onTap: () {
//                                              setState(() {
//
//                                                url=imgList1[index];
//                                                showLongToast("Product is selected ");
//                                              });
                                                          Navigator.push(
                                                            context,
                                                            MaterialPageRoute(
                                                                builder: (context) =>
                                                                    ProductDetails1(
                                                                        group![index]
                                                                            .productIs!)),
                                                          );
//
                                                        },
                                                        child: Column(
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .start,
                                                          children: <Widget>[
                                                            SizedBox(
                                                                height: 70,
                                                                child: Image.network(
                                                                    GroceryAppConstant
                                                                            .Product_Imageurl1 +
                                                                        group![index]
                                                                            .img!,
                                                                    fit: BoxFit
                                                                        .cover)
                                                                /*CachedNetworkImage(
                                                    fit: BoxFit.cover,
                                                    imageUrl:Constant.Product_Imageurl1+group[index].img,
//                                                  =="no-cover.png"? getImage(topProducts[index].productIs):topProducts[index].image,
                                                    placeholder: (context, url) =>
                                                        Center(
                                                            child:
                                                            CircularProgressIndicator()),
                                                    errorWidget:
                                                        (context, url, error) =>
                                                    new Icon(Icons.error),

                                                  ),*/
                                                                ),
                                                          ],
                                                        ),
                                                      ),
                                                    ),
                                                  )
                                                : Row();
                                          })
                                      : CircularProgressIndicator(),
                                ),
                              ],
                            )
                          : Row(),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: <Widget>[
                          Padding(
                            padding: EdgeInsets.only(
                                top: 8.0, left: 11.0, right: 8.0),
                            child: Text(
                              'RELATED PRODUCTS',
                              style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 15,
                                  fontFamily: 'Roboto',
                                  fontWeight: FontWeight.bold),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(
                                right: 8.0, top: 8.0, left: 8.0),
                            child: ElevatedButton(
                                child: Text('View All',
                                    style: TextStyle(color: Colors.white)),
                                onPressed: () {
                                  print(catid.length);
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) => Screen2(
                                            catid.length > 0 ? catid[0] : "0",
                                            "RELATED PRODUCTS")),
                                  );
                                }),
                          )
                        ],
                      ),
                      Container(
                        margin: EdgeInsets.symmetric(vertical: 8.0),
                        height: 235.0,
                        child: products1 != null
                            ? ListView.builder(
                                scrollDirection: Axis.horizontal,
                                itemCount: products1.length,
                                itemBuilder: (BuildContext context, int index) {
                                  return Container(
                                    width: 150.0,
                                    child: Card(
                                      shape: RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadius.circular(10.0),
                                      ),
                                      clipBehavior: Clip.antiAlias,
                                      child: InkWell(
                                        onTap: () {
                                          Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                                builder: (context) =>
                                                    ProductDetails(
                                                        products1[index])),
                                          );
//
                                        },
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: <Widget>[
                                            SizedBox(
                                              height: 165,
                                              width: double.infinity,
                                              child: CachedNetworkImage(
                                                fit: BoxFit.cover,
                                                imageUrl: GroceryAppConstant
                                                        .Product_Imageurl +
                                                    products1[index].img!,
//                                                  =="no-cover.png"? getImage(topProducts[index].productIs):topProducts[index].image,
                                                placeholder: (context, url) =>
                                                    Center(
                                                        child:
                                                            CircularProgressIndicator()),
                                                errorWidget:
                                                    (context, url, error) =>
                                                        new Icon(Icons.error),
                                              ),
                                            ),
                                            Expanded(
                                              child: Container(
                                                margin: EdgeInsets.only(
                                                    left: 5, right: 0, top: 5),
                                                padding: EdgeInsets.only(
                                                    left: 3, right: 5),
                                                color: GroceryAppColors.white,
                                                child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: <Widget>[
                                                    Text(
                                                      products1[index]
                                                          .productName!,
                                                      overflow:
                                                          TextOverflow.ellipsis,
                                                      maxLines: 1,
                                                      style: TextStyle(
                                                        fontSize: 12,
                                                        color: GroceryAppColors
                                                            .black,
                                                      ),
                                                    ),
                                                    SizedBox(
                                                      height: 8,
                                                    ),
                                                    Row(
                                                      children: [
                                                        Text(
                                                          '(\u{20B9} ${products1[index].buyPrice})',
                                                          overflow: TextOverflow
                                                              .ellipsis,
                                                          maxLines: 2,
                                                          style: TextStyle(
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w700,
                                                              fontStyle:
                                                                  FontStyle
                                                                      .italic,
                                                              fontSize: 12,
                                                              color:
                                                                  GroceryAppColors
                                                                      .black,
                                                              decoration:
                                                                  TextDecoration
                                                                      .lineThrough),
                                                        ),
                                                        Padding(
                                                          padding:
                                                              const EdgeInsets
                                                                  .only(
                                                                  left: 10),
                                                          child: Text(
                                                              '\u{20B9} ${calDiscount(products1[index].buyPrice ?? "", products1[index].discount ?? "")}',
                                                              style: TextStyle(
                                                                  color:
                                                                      GroceryAppColors
                                                                          .green,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w700,
                                                                  fontSize:
                                                                      12)),
                                                        ),
                                                      ],
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  );
                                })
                            : CircularProgressIndicator(),
                      ),
                    ],
                  ),
                ),
              ),
               )])
            ),
            ),
      );
    
  }

  productName1() {
    actualprice = int.parse(productdetails[0].buyPrice ?? "");
    total = actualprice;

    String mrp_price = calDiscount(
        productdetails[0].buyPrice ?? "", productdetails[0].discount ?? "");
    totalmrp = double.parse(mrp_price);

    Padding(
      padding: const EdgeInsets.only(top: 10.0, bottom: 5, left: 10),
      child: Text(
          productdetails[0].productName == null
              ? productdetails[0].productName ?? "".length.toString()
              : "sanjar",
          style: TextStyle(
            color: Colors.black,
            fontSize: 15,
            fontWeight: FontWeight.w400,
          )),
    );
  }

  priceold() {
    Padding(
      padding: const EdgeInsets.only(top: 2.0, bottom: 1),
      child: Text('\u{20B9} $total',
          style: TextStyle(
              fontWeight: FontWeight.w700,
              fontStyle: FontStyle.italic,
              color: GroceryAppColors.mrp,
              decoration: TextDecoration.lineThrough)),
    );
  }

  priceNew() {
    Padding(
      padding: const EdgeInsets.only(top: 2.0, bottom: 1),
      child: Text(
          totalmrp != null
              ? '\u{20B9} ${(totalmrp! * _count).toStringAsFixed(2)}'
              : '1000',
//                              total.toString()==null?'\u{20B9} $total':actualprice.toString(),
          style: TextStyle(
            color: GroceryAppColors.sellp,
            fontWeight: FontWeight.w700,
          )),
    );
  }

  productDetails() {
    Padding(
      padding: const EdgeInsets.only(left: 16.0, top: 8.0),
      child: Text(
        productdetails[0].productDescription ?? "",
        style: new TextStyle(
          color: Colors.black,
          fontSize: 14.0,
        ),
      ),
    );
  }

//  discountValue;
//  String adminper;
//  String adminpricevalue;
//  String costPrice;

  void _addToproducts(BuildContext context) {
    if (products == null) {
      ProductsCart st = new ProductsCart(
          pid: productdetails[0].productIs,
          pname: productdetails[0].productName,
          pimage: url,
          pprice: (totalmrp! * _count).toString(),
          pQuantity: _count,
          pcolor: _dropDownValue,
          psize: _dropDownValue1,
          pdiscription: productdetails[0].productDescription,
          sgst: sgst1.toString(),
          cgst: cgst1.toString(),
          discount: productdetails[0].discount,
          discountValue: dicountValue.toString(),
          adminper: productdetails[0].msrp,
          adminpricevalue: admindiscountprice.toString(),
          costPrice: total.toString(),
          shipping: productdetails[0].shipping,
          totalQuantity: productdetails[0].quantityInStock,
          varient: textval,
          mv: int.parse(productdetails[0].mv!),
          moq: '');
      dbmanager
          .insertStudent(st)
          .then((id) => {print('Student Added to Db ${id}')});
    }
  }

  WishlistsCart? nproducts;
  final DbProductManager1 dbmanager1 = new DbProductManager1();

  void _addToproducts1(BuildContext context) {
    if (nproducts == null) {
      WishlistsCart st1 = new WishlistsCart(
          pid: productdetails[0].productIs,
          pname: productdetails[0].productName,
          pimage: url,
          pprice: totalmrp.toString(),
          pQuantity: _count,
          pcolor: _dropDownValue,
          psize: _dropDownValue1,
          pdiscription: productdetails[0].productDescription,
          sgst: sgst1.toString(),
          cgst: cgst1.toString(),
          discount: productdetails[0].discount,
          discountValue: dicountValue.toString(),
          adminper: productdetails[0].msrp,
          adminpricevalue: admindiscountprice.toString(),
          costPrice: productdetails[0].buyPrice);
      dbmanager1.insertStudent(st1).then((id) => {
            setState(() {
              wishid = id;

              print('Student Added to Db ${wishid}');
              print(GroceryAppConstant.totalAmount);
            })
          });
    }
  }

  String calDiscount(String byprice, String discount2) {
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

  String calGst(String byprice, String sgst) {
    String returnStr;
    double discount = 0.0;
    returnStr = discount.toString();
    double byprice1 = double.parse(byprice);
    double discount1 = double.parse(sgst);

    discount = ((byprice1 * discount1) / (100.0 + discount1));

    returnStr = discount.toStringAsFixed(2);
    print(returnStr);
    return returnStr;
  }

  void showLongToast(String s) {
    Fluttertoast.showToast(
      msg: s,
      toastLength: Toast.LENGTH_LONG,
    );
  }

  String _parseHtmlString(String htmlString) {
    final document = parse(htmlString);
    final String parsedString =
        parse(document.body!.text).documentElement!.text;

    return parsedString;
  }

  Widget discription1(String Discription) {
    return Container(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: <Widget>[
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(left: 16.0, top: 8.0),
              child: Text(
                '${_parseHtmlString(Discription ?? "")}',
                overflow: TextOverflow.fade,
                style: new TextStyle(
                  color: Colors.black,
                  fontSize: 14.0,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget discription(String name, String Discription) {
    return Container(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.only(left: 16.0, top: 8.0),
            child: Text(
              name,
              overflow: TextOverflow.fade,
              style: new TextStyle(
                color: Colors.black,
                fontSize: 15.0,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(left: 16.0, top: 8.0),
              child: Text(
                Discription != null ? Discription : "",
                overflow: TextOverflow.fade,
                style: new TextStyle(
                  color: Colors.black,
                  fontSize: 14.0,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future _countList(int val) async {
    SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setInt("wcount", val);
  }
}
