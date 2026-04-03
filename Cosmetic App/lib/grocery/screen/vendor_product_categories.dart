import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:royalmart/Auth/signin.dart';
import 'package:royalmart/BottomNavigation/wishlist.dart';
import 'package:royalmart/grocery/General/AppConstant.dart';
import 'package:royalmart/dbhelper/CarrtDbhelper.dart';
import 'package:royalmart/dbhelper/database_helper.dart';
import 'package:royalmart/grocery/screen/mv_products.dart';
import 'package:royalmart/model/CategaryModal.dart';
import 'package:royalmart/model/productmodel.dart';
import 'package:royalmart/model/slidermodal.dart';
import 'package:royalmart/screen/MvProduct.dart';
import 'package:royalmart/screen/SearchScreen.dart';
import 'package:royalmart/screen/detailpage.dart';
// import 'package:page_indicator/page_indicator.dart';
import 'package:shared_preferences/shared_preferences.dart';

class VendorProductCategories extends StatefulWidget {
  final String title;
  final String mvid;
  final String catid;
  const VendorProductCategories(this.title, this.mvid, this.catid) : super();
  @override
  _VendorProductCategories createState() => _VendorProductCategories();
}

class _VendorProductCategories extends State<VendorProductCategories> {
  double? sgst1, cgst1, dicountValue, admindiscountprice;

  bool product = false;
  List<Products> products = [];
  bool flag = true;
  double? mrp, totalmrp = 000;
  int _count = 1;
  List<Products> products1 = [];

  String textval = "Select varient";

  int _current = 0;
  List<Categary> list1 = [];
  void gatinfoCount() async {
    SharedPreferences pref = await SharedPreferences.getInstance();

    int? Count = pref.getInt("itemCount");
    setState(() {
      if (Count == null) {
        GroceryAppConstant.groceryAppCartItemCount = 0;
      } else {
        GroceryAppConstant.groceryAppCartItemCount = Count;
      }
//      print(Constant.carditemCount.toString()+"itemCount");
    });
  }

  List<Slider1> sliderlist = <Slider1>[];

  @override
  void initState() {
    super.initState();
    gatinfoCount();
    getSliderforMedicalShop(widget.mvid).then((usersFromServe1) {
      if (this.mounted) {
        setState(() {
          sliderlist = usersFromServe1!;
        });
      }
    });
    get_CategoryBYMv(widget.mvid).then((usersFromServe) {
      if (this.mounted) {
        setState(() {
          list1 = usersFromServe!;
          if (list1.length == 0) {
            flagval = true;
          }
          print(list1.length);
        });
      }
    });

    getlist(countval);

    _scrollController.addListener(() {
      if (_scrollController.position.pixels ==
          _scrollController.position.maxScrollExtent) {
        setState(() {
          countval = countval + 10;
          getlist(countval);
        });
      }
    });
  }

  int countval = 0;
  ScrollController _scrollController = new ScrollController();
  bool flagval = false;
  getlist(int lim) {
    getTServicebymv_id(widget.mvid, widget.catid, lim.toString())
        .then((usersFromServe) {
      setState(() {
        products1.addAll(usersFromServe!);
        if (products1.length > 0) {
          product = true;
          print(product);
        }
      });
    });
  }

  double? _height;
  double? _width;
  @override
  void dispose() {
    _scrollController.dispose();
    // TODO: implement dispose
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    _height = MediaQuery.of(context).size.height;
    _width = MediaQuery.of(context).size.width;
    return Scaffold(
        backgroundColor: GroceryAppColors.white,
        appBar: AppBar(
          elevation: 0,
          flexibleSpace: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  GroceryAppColors.tela,
                  GroceryAppColors.telamoredeep,
                ],
              ),
            ),
          ),
          leading: Padding(
              padding: EdgeInsets.only(left: 0.0),
              child: InkWell(
                onTap: () {
                  if (Navigator.canPop(context)) {
                    Navigator.pop(context);
                  } else {
                    SystemNavigator.pop();
                  }
                },
                child: Icon(
                  Icons.arrow_back,
                  size: 26,
                  color: Colors.white,
                ),
              )),
          title: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Expanded(
                child: Padding(
                  padding: EdgeInsets.only(right: 20),
                  child: Text(
                    widget.title.isEmpty ? "Products" : widget.title,
                    maxLines: 1,
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                ),
              ),
              Row(
                children: [
                  InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => WishList()),
                      );
                    },
                    child: Stack(
                      children: <Widget>[
                        Padding(
                          padding: EdgeInsets.only(top: 13),
                          child: Icon(
                            Icons.shopping_cart_outlined,
                            color: Colors.white,
                            size: 26,
                          ),
                        ),
                        showCircle(),
                      ],
                    ),
                  )
                ],
              ),
            ],
          ),
        ),
        body: CustomScrollView(slivers: <Widget>[
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) => Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  sliderlist.length > 0
                      ? Container(
                          height: MediaQuery.of(context).size.height / 4,
                          width: _width,
                          child: Stack(
                            children: <Widget>[
                              ClipRRect(
                                borderRadius: BorderRadius.only(
                                  bottomLeft: Radius.circular(20),
                                  bottomRight: Radius.circular(20),
                                ),
                                child: PageView.builder(
                                    itemCount: sliderlist.length,
                                    itemBuilder: (BuildContext context, int i) {
                                      return Container(
                                        child: CachedNetworkImage(
                                          fit: BoxFit.cover,
                                          imageUrl:
                                              GroceryAppConstant.Base_Imageurl +
                                                  sliderlist[i].img!,
                                          placeholder: (context, url) => Center(
                                            child: CircularProgressIndicator(
                                              color: GroceryAppColors.tela,
                                            ),
                                          ),
                                          errorWidget: (context, url, error) =>
                                              Icon(
                                            Icons.image,
                                            color: Colors.grey,
                                            size: 50,
                                          ),
                                        ),
                                      );
                                    }),
                              ),
                              // Simple page indicator at bottom
                              Positioned(
                                bottom: 10,
                                left: 0,
                                right: 0,
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: List.generate(
                                    sliderlist.length,
                                    (index) => Container(
                                      margin:
                                          EdgeInsets.symmetric(horizontal: 4.0),
                                      width: 8.0,
                                      height: 8.0,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: Colors.white.withOpacity(0.7),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          )

//                    Image.network( list.restaurantPhoto!=null?
//                      list.restaurantPhoto:"",
//                      fit: BoxFit.cover,
//                    )

                          )
                      : Container(),

                  SizedBox(
                    height: 20,
                  ),

                  flagval
                      ? Container(
                          margin: EdgeInsets.only(top: 200),
                          child: Center(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Container(
                                  padding: EdgeInsets.all(20),
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      colors: [
                                        GroceryAppColors.tela.withOpacity(0.1),
                                        GroceryAppColors.telamoredeep
                                            .withOpacity(0.1),
                                      ],
                                    ),
                                    shape: BoxShape.circle,
                                  ),
                                  child: Icon(
                                    Icons.category_outlined,
                                    size: 60,
                                    color: GroceryAppColors.tela,
                                  ),
                                ),
                                SizedBox(height: 16),
                                Text(
                                  "Not Available",
                                  style: TextStyle(
                                    fontSize: 18,
                                    color: GroceryAppColors.telamoredeep,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        )
                      : list1.length > 0
                          ? Container(
                              color: Colors.white,
                              child: GridView.count(
                                physics: ClampingScrollPhysics(),
                                controller: new ScrollController(
                                    keepScrollOffset: false),
                                shrinkWrap: true,
                                crossAxisCount: 3,
                                childAspectRatio: .7,
                                // crossAxisSpacing: 7,
                                mainAxisSpacing: 14,
                                padding: EdgeInsets.only(
                                    left: 10, top: 10, right: 10, bottom: 60),
                                children: List.generate(
                                  list1.length,
                                  (index) => GestureDetector(
                                    onTap: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                            builder: (context) => MvProducts(
                                                list1[index].pCats,
                                                widget.mvid,
                                                list1[index].pcatId)),
                                      );
                                    },
                                    child: Stack(
                                      children: <Widget>[
                                        Card(
                                          color: Colors.white,
                                          elevation: 3,
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(16),
                                          ),
                                          shadowColor: GroceryAppColors.tela
                                              .withOpacity(0.2),
                                          child: Column(
                                            children: [
                                              Expanded(
                                                child: Container(
                                                  decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.vertical(
                                                      top: Radius.circular(16),
                                                    ),
                                                    gradient: LinearGradient(
                                                      colors: [
                                                        GroceryAppColors.tela
                                                            .withOpacity(0.05),
                                                        GroceryAppColors
                                                            .telamoredeep
                                                            .withOpacity(0.05),
                                                      ],
                                                    ),
                                                  ),
                                                  child: list1[index]
                                                          .img!
                                                          .isEmpty
                                                      ? Image.asset(
                                                          "assets/images/logo.png",
                                                          fit: BoxFit.contain,
                                                        )
                                                      : ClipRRect(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .vertical(
                                                            top:
                                                                Radius.circular(
                                                                    16),
                                                          ),
                                                          child: Image.network(
                                                            GroceryAppConstant
                                                                    .base_url +
                                                                "manage/uploads/p_category/" +
                                                                list1[index]
                                                                    .img!,
                                                            fit: BoxFit.cover,
                                                          ),
                                                        ),
                                                ),
                                              ),
                                              Container(
                                                padding: EdgeInsets.only(
                                                    left: 5,
                                                    right: 5,
                                                    bottom: 5,
                                                    top: 5),
                                                alignment: Alignment.center,
                                                width: MediaQuery.of(context)
                                                    .size
                                                    .width,
                                                height: 40,
                                                decoration: BoxDecoration(
                                                  color: Colors.white,
                                                  borderRadius:
                                                      BorderRadius.vertical(
                                                    bottom: Radius.circular(16),
                                                  ),
                                                ),
                                                child: Text(
                                                  list1[index].pCats ?? "",
                                                  textAlign: TextAlign.center,
                                                  maxLines: 2,
                                                  style: TextStyle(
                                                      color: GroceryAppColors
                                                          .telamoredeep,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      fontSize: 12),
                                                ),
                                              )
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ))
                          : Center(
                              child: CircularProgressIndicator(
                                color: GroceryAppColors.tela,
                              ),
                            ),
                  /* list1.length > 0
                          ? Container(
                              height: MediaQuery.of(context).size.height / 1.65,
                              child: ListView.builder(
                                itemCount: list1.length,
                                shrinkWrap: true,
                                primary: false,
                                //scrollDirection: Axis.horizontal,
                                itemBuilder: (context, index) {
                                  return Container(
                                    width: MediaQuery.of(context).size.width,
                                    height: 120,
                                    child: Card(
                                      elevation: 3,
                                      color: AppColors.tela,
                                    ),
                                  );
                                },
                              ),
                            )
                          : Center(child: CircularProgressIndicator())*/
                  //  : Container(
                  // child: Center(
                  //   child: Text("No product is avaliable"),)),

                  // )

//            showTab(),
                ],
              ),
              childCount: 1,
            ),
          )
        ]));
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

  int? total;

  _displayDialog(BuildContext context, String id, int index1) async {
    return showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            scrollable: true,
            title: Row(
              children: [
                Container(
                  padding: EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        GroceryAppColors.tela.withOpacity(0.2),
                        GroceryAppColors.telamoredeep.withOpacity(0.2),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(
                    Icons.tune,
                    color: GroceryAppColors.tela,
                    size: 24,
                  ),
                ),
                SizedBox(width: 12),
                Text(
                  'Select Variant',
                  style: TextStyle(
                    color: GroceryAppColors.telamoredeep,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            content: Container(
              width: double.maxFinite,
              height: 200,
              child: FutureBuilder(
                  future: getPvarient(id),
                  builder: (context, snapshot) {
                    if (snapshot.hasData) {
                      return ListView.builder(
                          scrollDirection: Axis.vertical,
                          itemCount: snapshot.data!.length == null
                              ? 0
                              : snapshot.data!.length,
                          itemBuilder: (BuildContext context, int index) {
                            return Container(
                              width: snapshot.data![index] != 0 ? 130.0 : 230.0,
                              color: Colors.white,
                              margin: EdgeInsets.only(right: 10, bottom: 8),
                              child: InkWell(
                                onTap: () {
                                  setState(() {
                                    products1[index1].buyPrice =
                                        snapshot.data![index].price;
                                    products1[index1].discount =
                                        snapshot.data![index].discount;
                                    products1[index1].youtube =
                                        snapshot.data![index].variant;

                                    Navigator.pop(context);
                                  });
                                },
                                child: Container(
                                  padding: EdgeInsets.symmetric(
                                      vertical: 8, horizontal: 10),
                                  decoration: BoxDecoration(
                                    color:
                                        GroceryAppColors.tela.withOpacity(0.05),
                                    borderRadius: BorderRadius.circular(10),
                                    border: Border.all(
                                      color: GroceryAppColors.tela
                                          .withOpacity(0.2),
                                    ),
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: <Widget>[
                                      Text(
                                        snapshot.data![index].variant ?? "",
                                        overflow: TextOverflow.ellipsis,
                                        maxLines: 2,
                                        style: TextStyle(
                                          fontSize: 15,
                                          color: GroceryAppColors.telamoredeep,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          });
                    }
                    return Center(
                      child: CircularProgressIndicator(
                        color: GroceryAppColors.tela,
                      ),
                    );
                  }),
            ),
            actions: <Widget>[
              TextButton(
                child: Text(
                  'CANCEL',
                  style: TextStyle(
                    color: Colors.grey[700],
                    fontWeight: FontWeight.bold,
                  ),
                ),
                onPressed: () {
                  Navigator.of(context).pop();
                },
              )
            ],
          );
        });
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
      String totalQun,
      String varient,
      String mv) {
    if (products2 == null) {
//      print(pID+"......");
//      print(p_name);
//      print(image);
//      print(price);
//      print(quantity);
//      print(c_val);
//      print(p_size);
//      print(p_disc);
//      print(sgst);
//      print(cgst);
//      print(discount);
//      print(dis_val);
//      print(adminper);
//      print(adminper_val);
//      print(cost_price);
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
      dbmanager.insertStudent(st).then((id) => {
            showLongToast(" Products  is added to cart "),
            print(' Added to Db ${id}')
          });
    }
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
}
