import 'dart:convert';
import 'dart:developer';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:royalmart/constent/app_constent.dart';
import 'package:royalmart/Auth/signin.dart';
import 'package:royalmart/grocery/BottomNavigation/wishlist.dart';
import 'package:royalmart/grocery/General/AppConstant.dart';
import 'package:royalmart/grocery/dbhelper/CarrtDbhelper.dart';
import 'package:royalmart/grocery/dbhelper/database_helper.dart';
import 'package:royalmart/grocery/model/CategaryModal.dart';
import 'package:royalmart/grocery/model/Gallerymodel.dart';
import 'package:royalmart/grocery/model/productmodel.dart';
import 'package:royalmart/grocery/model/slidermodal.dart';
import 'package:royalmart/grocery/screen/SearchScreen.dart';
import 'package:royalmart/grocery/screen/detailpage.dart';
import 'package:royalmart/grocery/screen/detailpage1.dart';
import 'package:royalmart/grocery/screen/productlist.dart';
import 'package:royalmart/grocery/screen/secondtabview.dart';
import 'package:new_version/new_version.dart';
import 'package:royalmart/grocery/screen/vendor_Screen.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:http/http.dart' as http;

Future<PromotionBanner> createAlbum(String shop_id) async {
  var body = {"shop_id": GroceryAppConstant.Shop_id};
  final response = await http.post(
      Uri.parse('https://www.bigwelt.com/api/app-promo-banner.php'),
      body: body);
  print("response------>" + response.body);

  print("jsonDecode(response.body)---> ${jsonDecode(response.body)}");
  if (response.statusCode == 200) {
    // If the server did return a 201 CREATED response,
    // then parse the JSON.
    return PromotionBanner.fromJson(jsonDecode(response.body));
  } else {
    // If the server did not return a 201 CREATED response,
    // then throw an exception.
    throw Exception('Failed to create album.');
  }
}

class PromotionBanner {
  String? shopId;
  String? images;
  bool? status;
  String? msg;
  String? path;

  PromotionBanner({this.shopId, this.images, this.status, this.msg, this.path});

  PromotionBanner.fromJson(Map<String, dynamic> json) {
    shopId = json['shop_id'];
    images = json['images'];
    status = json['status'];
    msg = json['msg'];
    path = json['path'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['shop_id'] = this.shopId;
    data['images'] = this.images;
    data['status'] = this.status;
    data['msg'] = this.msg;
    data['path'] = this.path;
    return data;
  }
}

class GroceryAppHomeScreen extends StatefulWidget {
  @override
  GroceryAppHomeScreenState createState() => GroceryAppHomeScreenState();
}

class GroceryAppHomeScreenState extends State<GroceryAppHomeScreen> {
  static int cartvalue = 0;

  bool progressbar = true;

  static List<String> imgList5 = [
    'https://www.liveabout.com/thmb/y4jjlx2A6PVw_QYG4un_xJSFGBQ=/400x250/filters:no_upscale():max_bytes(150000):strip_icc()/asos-plus-size-maxi-dress-56e73ba73df78c5ba05773ab.jpg',
    'https://www.thebalanceeveryday.com/thmb/lMeVfLyCZWVPdU5eyjFLyK4AYQs=/400x250/filters:no_upscale():max_bytes(150000):strip_icc()/metrostyle-catalog-df95d1ece06c4197b1da85e316a05f90.jpg',
    'https://rukminim1.flixcart.com/image/400/450/k3xcdjk0pkrrdj/sari/h/d/x/free-multicolor-combosr-28001-ishin-combosr-28001-original-imafa5257bxdzm5j.jpeg?q=90',
    'https://i.pinimg.com/474x/62/4e/ce/624ece8daf9650f1a382995b340dc1e9.jpg'
  ];

  static List<Categary> list = <Categary>[]; // Product categories
  static List<Categary> list1 = <Categary>[]; // Vendor categories
  static List<Categary> list2 = <Categary>[];
  static List<Slider1> sliderlist = <Slider1>[];

  static List<Products> topProducts = [];
  static List<Products> topProducts1 = [];

  static List<Products> dilofdayProducts = [];
  static List<Slider1> bannerSlider = [];
  List<Gallery> galiryImage = [];
  final List<String> imgL = [];
  List<Products> products1 = [];
  List<Products> products3 = [];
  List<Products> bestProducts = [];
  static List reversedilofdayProducts = [];
  static List reversedtopProducts = [];
  static List revesreProducts3 = [];

  double? sgst1, cgst1, dicountValue, admindiscountprice;
  PromotionBanner promotionBanner = PromotionBanner();
  String imageUrl = '';

  double? mrp, totalmrp = 000;
  int _count = 1;

  // PackageInfo packageInfo ;
  // AppUpdateInfo _updateInfo;
  String lastversion = "0";
  int? valcgeck;
  GlobalKey<ScaffoldState> _scaffoldKey = new GlobalKey();

  // Infinite scrolling variables for trending products
  ScrollController _trendingScrollController = ScrollController();
  bool _isLoadingMoreTrending = false;
  int _trendingPage = 0;
  bool _hasMoreTrendingData = true;

  /* Future<void> checkForUpdate(BuildContext contex) async {
    packageInfo = await PackageInfo.fromPlatform();
    String version = packageInfo.version;
    lastversion=version.substring(version.lastIndexOf(".")+1);
    InAppUpdate.checkForUpdate().then((info) {
      setState(() {
        valcgeck=int.parse(lastversion);
        _updateInfo = info;
        if(_updateInfo?.updateAvailable){
          Showpop();
        }
        _updateInfo?.updateAvailable == true;
        print(_updateInfo);
        print(version);
        print(_updateInfo.availableVersionCode-valcgeck);
        print(lastversion);
        print("_updateInfo.......");

//        showDilogue(contex);
        print(_updateInfo);
      });
    }).catchError((e) => _showError(e));
  }*/

  getPackageInfo() async {
    NewVersion newVersion = NewVersion();
    final status = await newVersion.getVersionStatus();
    // status.canUpdate; // (true)
    // status.localVersion ;// (1.2.1)
    // status.storeVersion; // (1.2.3)
    // status.appStoreLink;
    newVersion.showAlertIfNecessary(context: context);
    // print(status.canUpdate);
    // print(status.localVersion);
    // print(status.storeVersion);
    // print(status.appStoreLink);
  }

  final addController = TextEditingController();

  late Position position;

  getAddress(double lat, double long) async {
    var addresses = await placemarkFromCoordinates(lat, long);
    var first = addresses.first;

    setState(() {
      var address = first.subLocality.toString() +
          " " +
          first.subAdministrativeArea.toString() +
          " " +
          first.subThoroughfare.toString() +
          " " +
          first.thoroughfare.toString();

      addController.text = address.replaceAll("null", "");
      // print('Rahul ${address}');
      // pref.setString("lat", lat.toString());
      // pref.setString("lat", lat.toString());
      // pref.setString("add", address.toString().replaceAll("null", ""));
    });
  }

  void _getCurrentLocation() async {
    Position res = await Geolocator.getCurrentPosition();
    if (mounted) {
      setState(() {
        position = res;
        GroceryAppConstant.latitude = position.latitude;
        GroceryAppConstant.longitude = position.longitude;
        print(
            ' lat ${GroceryAppConstant.latitude},${GroceryAppConstant.longitude}');
        getAddress(GroceryAppConstant.latitude, GroceryAppConstant.longitude);
      });
    }
  }

  @override
  void initState() {
    _getCurrentLocation();
    super.initState();

    // Initialize infinite scrolling for trending products
    _trendingScrollController.addListener(_onTrendingScroll);

    if (GroceryAppConstant.Checkupdate) {
      getPackageInfo();
      GroceryAppConstant.Checkupdate = false;
    }
    // Load product categories (p_category)
    DatabaseHelper.getData("0").then((productCategories) {
      if (this.mounted) {
        setState(() {
          list = productCategories!;
        });
      }
    });

    // Load vendor categories (mv_cats) using new API
    DatabaseHelper.getMvList().then((vendorCategories) {
      if (this.mounted) {
        setState(() {
          list1 = vendorCategories ?? [];
          print("Loaded ${list1.length} vendor categories from mv_cats API");
        });
      }
    });

    DatabaseHelper.getSlider().then((usersFromServe1) {
      if (this.mounted) {
        setState(() {
          sliderlist = usersFromServe1!;
        });
      }
    });

    DatabaseHelper.getTopProduct("day", "0").then((usersFromServe) {
      if (this.mounted) {
        setState(() {
          topProducts1 = usersFromServe!;
        });
      }
    });
    DatabaseHelper.getTopProduct("top", "50").then((usersFromServe) {
      if (this.mounted) {
        setState(() {
          topProducts = usersFromServe!; // Top/trending products for the main grid
          // Filter out any duplicates in initial load
          Set<String> seenIds = <String>{};
          topProducts = topProducts.where((product) {
            String productId = product.productIs ?? "";
            if (productId.isEmpty || seenIds.contains(productId)) {
              return false;
            }
            seenIds.add(productId);
            return true;
          }).toList();
          print("Loaded ${topProducts.length} top products for main grid");
        });
      }
    });
    DatabaseHelper.getTopProduct1("new", "1000").then((usersFromServe) {
      if (this.mounted) {
        setState(() {
          dilofdayProducts =
              usersFromServe!; // Increased limit to show all new arrival products
        });
      }
    });
    DatabaseHelper.getfeature("yes", "10").then((usersFromServe) {
      if (this.mounted) {
        setState(() {
          products1 = usersFromServe ?? []; // Featured products for horizontal section
          // If no featured products, fall back to showing all products
          if (products1.isEmpty) {
            print("No featured products found, loading all products as fallback");
            DatabaseHelper.getTopProduct1("new", "50").then((fallbackProducts) {
              if (this.mounted) {
                setState(() {
                  products1 = fallbackProducts ?? [];
                  print("Loaded ${products1.length} fallback products for featured section");
                });
              }
            });
          } else {
            print("Loaded ${products1.length} featured products");
          }
        });
      }
    });
    DatabaseHelper.getTopProduct("best", "0").then((usersFromServe) {
      if (this.mounted) {
        setState(() {
          bestProducts = usersFromServe!;
        });
      }
    });

    getBanner().then((usersFromServe) {
      if (this.mounted) {
        setState(() {
          bannerSlider = usersFromServe!;
        });
      }
    });
    DatabaseHelper.getPromotionBanner(GroceryAppConstant.Shop_id).then((value) {
      if (this.mounted && value != null) {
        print("valueee--> ${value.path}");
        promotionBanner = value;
        imageUrl = value.path ?? '';
        setState(() {});

        print("my url--------->");
        if (promotionBanner.path != null && promotionBanner.images != null) {
          print(GroceryAppConstant.mainurl +
              promotionBanner.path! +
              promotionBanner.images!);
          var url = GroceryAppConstant.mainurl +
              promotionBanner.path! +
              promotionBanner.images!;
        }
      }
    });
  }

  @override
  void dispose() {
    // TODO: implement dispose
    addController.dispose();
    _trendingScrollController.dispose(); // Dispose scroll controller
    super.dispose();
  }

  // Infinite scrolling methods for trending products
  void _onTrendingScroll() {
    if (_trendingScrollController.position.pixels ==
            _trendingScrollController.position.maxScrollExtent &&
        !_isLoadingMoreTrending &&
        _hasMoreTrendingData) {
      _loadMoreTrendingProducts();
    }
  }

  Future<void> _loadMoreTrendingProducts() async {
    if (_isLoadingMoreTrending) return;

    setState(() {
      _isLoadingMoreTrending = true;
    });

    try {
      _trendingPage++;
      // Calculate start position for pagination (50 for initial + 20 per additional page)
      int startPosition = 50 + (_trendingPage - 1) * 20;

      // Use a custom method to get products with start parameter
      String link = GroceryAppConstant.base_url +
          "manage/api/products/all/?X-Api-Key=" +
          GroceryAppConstant.API_KEY +
          "&start=" +
          startPosition.toString() +
          "&limit=20" +
          "&deals=top" +
          "&field=shop_id&filter=" +
          GroceryAppConstant.Shop_id +
          "&loc_id=" +
          GroceryAppConstant.cityid;
      print("Loading more trending products: $link");

      final response = await http.get(Uri.parse(link));

      if (response.statusCode == 200 && mounted) {
        var responseData = json.decode(response.body);
        List<dynamic> galleryArray = responseData["data"]["products"];
        List<Products> newProducts = Products.getListFromJson(galleryArray);

        if (newProducts.isNotEmpty) {
          // Create a set of existing product IDs to check for duplicates
          Set<String> existingProductIds =
              topProducts.map((p) => p.productIs ?? "").toSet();

          // Filter out products that already exist
          List<Products> uniqueNewProducts = newProducts.where((product) {
            String productId = product.productIs ?? "";
            return productId.isNotEmpty &&
                !existingProductIds.contains(productId);
          }).toList();

          if (uniqueNewProducts.isNotEmpty) {
            setState(() {
              topProducts.addAll(uniqueNewProducts);
              _isLoadingMoreTrending = false;
            });
            print(
                "Added ${uniqueNewProducts.length} new unique trending products. Total: ${topProducts.length}");
          } else {
            // No new unique products found, stop loading more
            setState(() {
              _hasMoreTrendingData = false;
              _isLoadingMoreTrending = false;
            });
            print(
                "No new unique trending products found. Stopping infinite scroll.");
          }
        } else {
          setState(() {
            _hasMoreTrendingData = false;
            _isLoadingMoreTrending = false;
          });
          print("No more trending products available from API");
        }
      } else {
        setState(() {
          _hasMoreTrendingData = false;
          _isLoadingMoreTrending = false;
        });
      }
    } catch (e) {
      print("Error loading more trending products: $e");
      setState(() {
        _isLoadingMoreTrending = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    reversedilofdayProducts = dilofdayProducts.reversed.toList();
    revesreProducts3 = products3.reversed.toList();
    reversedtopProducts = topProducts.reversed.toList();
    var size = MediaQuery.of(context).size;
    final double itemHeight = (size.height - kToolbarHeight - 10) / 3;
    final double itemWidth = size.width / 2;
//    showDilogue(context);
    return Material(
      child: SafeArea(
        child: Scaffold(
          backgroundColor: GroceryAppColors.white,
          body: Column(
            children: [
              // Modern White Header Section
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                      offset: Offset(0, 2),
                    ),
                  ],
                ),
                child: SafeArea(
                  bottom: false,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10.0, vertical: 6.0),
                    child: Column(
                      children: [
                        // App Header with Location
                        Row(
                          children: [
                            Container(
                              padding: EdgeInsets.all(6),
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [
                                    const Color.fromARGB(255, 236, 16, 104),
                                    const Color.fromARGB(255, 222, 13, 83),
                                  ],
                                ),
                                borderRadius: BorderRadius.circular(8),
                                boxShadow: [
                                  BoxShadow(
                                    color:
                                        GroceryAppColors.tela.withOpacity(0.2),
                                    blurRadius: 4,
                                    offset: Offset(0, 1),
                                  ),
                                ],
                              ),
                              child: Icon(
                                Icons.location_on,
                                color: Colors.white,
                                size: 16,
                              ),
                            ),
                            SizedBox(width: 6),
                            Expanded(
                              child: GestureDetector(
                                onTap: () {
                                  _getCurrentLocation();
                                },
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Deliver to",
                                      style: TextStyle(
                                        color: Colors.grey[600],
                                        fontSize: 9,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                    Text(
                                      addController.text.isEmpty
                                          ? "Select Location"
                                          : addController.text,
                                      style: TextStyle(
                                        color: GroceryAppColors.telamoredeep,
                                        fontSize: 10,
                                        fontWeight: FontWeight.w600,
                                      ),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            SizedBox(width: 8),

                          ],
                        ),
                        SizedBox(height: 12),

                        // Modern Search Bar
                        Container(
                          height: 44,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: [
                                Color(0xFFF8F9FA),
                                Colors.white,
                              ],
                            ),
                            borderRadius: BorderRadius.circular(22),
                            border: Border.all(
                              color: GroceryAppColors.tela.withOpacity(0.2),
                              width: 1,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: GroceryAppColors.tela.withOpacity(0.08),
                                blurRadius: 8,
                                offset: Offset(0, 2),
                              ),
                            ],
                          ),
                          child: Material(
                            color: Colors.transparent,
                            child: InkWell(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) => UserFilterDemo()),
                                );
                              },
                              borderRadius: BorderRadius.circular(22),
                              child: Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 16),
                                child: Row(
                                  children: [
                                    Container(
                                      padding: EdgeInsets.all(5),
                                      decoration: BoxDecoration(
                                        gradient: LinearGradient(
                                          colors: [
                                            const Color.fromARGB(
                                                255, 214, 19, 58),
                                            const Color.fromARGB(
                                                255, 225, 10, 93),
                                          ],
                                        ),
                                        borderRadius: BorderRadius.circular(6),
                                      ),
                                      child: Icon(
                                        Icons.search,
                                        color: Colors.white,
                                        size: 16,
                                      ),
                                    ),
                                    SizedBox(width: 10),
                                    Expanded(
                                      child: Text(
                                        "Search for any product...",
                                        style: TextStyle(
                                          color: Colors.grey[600],
                                          fontSize: 12,
                                          fontWeight: FontWeight.w400,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: 8),
                      ],
                    ),
                  ),
                ),
              ),

              // Scrollable Content
              Expanded(
                child: SingleChildScrollView(
                  controller:
                      _trendingScrollController, // Move scroll controller here
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      // Container(
                      //   margin: EdgeInsets.only(left: 10, top: 10),
                      //   child: Row(
                      //     crossAxisAlignment: CrossAxisAlignment.center,
                      //     mainAxisAlignment: MainAxisAlignment.start,
                      //     children: [
                      //       Icon(
                      //         Icons.location_on,
                      //         size: 20,
                      //         color:
                      //             Theme.of(context).textTheme.bodyText1.color,
                      //       ),
                      //       SizedBox(
                      //           width: Dimensions.PADDING_SIZE_EXTRA_SMALL),
                      //       Container(
                      //         width: MediaQuery.of(context).size.width / 1.7,
                      //         child: Text(
                      //           addController.text.isEmpty
                      //               ? "Click here to get your location"
                      //               : addController.text,
                      //           style: robotoRegular.copyWith(
                      //             color: Theme.of(context)
                      //                 .textTheme
                      //                 .bodyText1
                      //                 .color,
                      //             fontSize: Dimensions.fontSizeSmall,
                      //           ),
                      //           maxLines: 1,
                      //           overflow: TextOverflow.ellipsis,
                      //         ),
                      //       ),
                      //       Icon(Icons.arrow_drop_down, color: Colors.black),
                      //       InkWell(
                      //         onTap: () {
                      //           Navigator.push(
                      //             context,
                      //             MaterialPageRoute(
                      //                 builder: (context) => UserFilterDemo()),
                      //           );
                      //         },
                      //         child: Container(
                      //           height: 40,
                      //           width: 40,
                      //           child: Card(
                      //             elevation: 3,
                      //             shape: RoundedRectangleBorder(
                      //               borderRadius: BorderRadius.circular(10),
                      //             ),
                      //             color: GroceryAppColors.tela,
                      //             child: Icon(
                      //               Icons.search,
                      //               color: GroceryAppColors.white,
                      //             ),
                      //           ),
                      //         ),
                      //       ),
                      //       InkWell(
                      //         onTap: () {
                      //           Navigator.push(
                      //             context,
                      //             MaterialPageRoute(
                      //               builder: (context) => WishList(),
                      //             ),
                      //           );
                      //         },
                      //         child: Container(
                      //           height: 40,
                      //           width: 40,
                      //           child: Card(
                      //             elevation: 3,
                      //             shape: RoundedRectangleBorder(
                      //               borderRadius: BorderRadius.circular(10),
                      //             ),
                      //             color: GroceryAppColors.tela,
                      //             child: Icon(
                      //               Icons.shopping_cart,
                      //               color: GroceryAppColors.white,
                      //             ),
                      //           ),
                      //         ),
                      //       ),
                      //       SizedBox(
                      //         width: 5,
                      //       ),
                      //     ],
                      //   ),
                      // ),

                      /* Container(
                      color:GroceryAppColors.tela,
                      child: GestureDetector(
                        onTap: () {
                          _getCurrentLocation();
                          // Navigator.push(context, MaterialPageRoute(builder: (context) => UserFilterDemo()),);
                        },
                        child: Card(
                          color:GroceryAppColors.tela,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10.0),
                          ),
                          elevation: 0.0,
                          child: Container(
                            margin: EdgeInsets.only(top: 0, bottom: 8),
                            child: Padding(
                              padding: const EdgeInsets.only(left: 8, right: 8),
                              child: Material(
                                color: Colors.white,
                                elevation: 0.0,
                                shape: RoundedRectangleBorder(
                                  side: BorderSide(
                                    color: Colors.white,
                                  ),
                                  borderRadius: BorderRadius.all(
                                    Radius.circular(10),
                                  ),
                                ),
                                clipBehavior: Clip.antiAlias,
                                child: InkWell(
                                    onTap: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(builder: (context) => UserFilterDemo()),
                                      );
                                    },
                                    child: TextField(
                                      enabled: false,
                                      obscureText: false,
                                      decoration: InputDecoration(
                                          hintText: "                        Search for any product",
                                          hintStyle: TextStyle(fontSize: 14.0, color: Colors.grey),
                                          suffixIcon: Icon(
                                            Icons.search,
                                            color:GroceryAppColors.tela,
                                          )),
                                    )),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),*/
                      bannerSlider != null
                          ? bannerSlider.length > 0
                              ? Container(
                                  height: 180.0,
                                  child: bannerSlider != null
                                      ? bannerSlider.length > 0
                                          ? PageView.builder(
                                              itemCount: bannerSlider.length,
                                              itemBuilder: (ctx, index) {
                                                return Container(
                                                  child: GestureDetector(
                                                    onTap: () {
                                                      if (!bannerSlider[index]
                                                          .title!
                                                          .isEmpty) {
                                                        Navigator.push(
                                                          context,
                                                          MaterialPageRoute(
                                                              builder: (context) =>
                                                                  Screen2(
                                                                      sliderlist[index]
                                                                              .title ??
                                                                          "",
                                                                      "")),
                                                        );
                                                      } else if (!bannerSlider[
                                                              index]
                                                          .description!
                                                          .isEmpty) {
                                                        Navigator.push(
                                                          context,
                                                          MaterialPageRoute(
                                                              builder: (context) =>
                                                                  ProductDetails1(
                                                                      bannerSlider[index]
                                                                              .description ??
                                                                          "")),
                                                        );
//
                                                      }
                                                    },
                                                    child: Container(
                                                        margin: EdgeInsets.only(
                                                            left: 5.0,
                                                            right: 5),
                                                        child: ClipRRect(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .all(Radius
                                                                        .circular(
                                                                            8.0)),
                                                            child:
                                                                CachedNetworkImage(
                                                              width:
                                                                  MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .width,
                                                              fit: BoxFit.fill,
                                                              imageUrl: GroceryAppConstant
                                                                      .Base_Imageurl +
                                                                  bannerSlider[
                                                                          index]
                                                                      .img!,
                                                              placeholder: (context,
                                                                      url) =>
                                                                  Center(
                                                                      child:
                                                                          CircularProgressIndicator()),
                                                              errorWidget: (context,
                                                                      url,
                                                                      error) =>
                                                                  new Icon(Icons
                                                                      .error),
                                                            ))),
                                                  ),
                                                );
                                              },
                                            )
                                          : Center(
                                              child: CircularProgressIndicator(
                                                backgroundColor:
                                                    GroceryAppColors.tela,
                                              ),
                                            )
                                      : Row())
                              : Container()
                          : Container(),
                      // Modern Category Section
                      list.length > 0
                          ? Container(
                              margin: EdgeInsets.only(top: 16),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // Modern Section Header
                                  Container(
                                    padding: EdgeInsets.symmetric(
                                        horizontal: 16, vertical: 12),
                                    decoration: BoxDecoration(
                                      gradient: LinearGradient(
                                        begin: Alignment.centerLeft,
                                        end: Alignment.centerRight,
                                        colors: [
                                          Colors.white,
                                          GroceryAppColors.tela
                                              .withOpacity(0.05),
                                        ],
                                      ),
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              "Shop by Category",
                                              style: TextStyle(
                                                color: GroceryAppColors
                                                    .telamoredeep,
                                                fontSize: 18,
                                                fontWeight: FontWeight.bold,
                                                letterSpacing: 0.3,
                                              ),
                                            ),
                                            SizedBox(height: 2),
                                            Text(
                                              "Find what you're looking for",
                                              style: TextStyle(
                                                color: GroceryAppColors.tela,
                                                fontSize: 12,
                                                fontWeight: FontWeight.w500,
                                              ),
                                            ),
                                          ],
                                        ),
                                        Container(
                                          padding: EdgeInsets.all(8),
                                          decoration: BoxDecoration(
                                            gradient: LinearGradient(
                                              colors: [
                                                const Color.fromARGB(
                                                    255, 219, 9, 86),
                                                const Color.fromARGB(
                                                    255, 225, 11, 61),
                                              ],
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(12),
                                            boxShadow: [
                                              BoxShadow(
                                                color: GroceryAppColors.tela
                                                    .withOpacity(0.3),
                                                blurRadius: 8,
                                                offset: Offset(0, 4),
                                              ),
                                            ],
                                          ),
                                          child: Icon(
                                            Icons.grid_view_rounded,
                                            color: Colors.white,
                                            size: 20,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),

                                  // Modern Category Grid
                                  Container(
                                    padding: EdgeInsets.all(16),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.black.withOpacity(0.03),
                                          blurRadius: 6,
                                          offset: Offset(0, -1),
                                        ),
                                      ],
                                    ),
                                    child: GridView.count(
                                      physics: NeverScrollableScrollPhysics(),
                                      shrinkWrap: true,
                                      crossAxisCount: 4,
                                      childAspectRatio: 0.9,
                                      crossAxisSpacing: 12,
                                      mainAxisSpacing: 16,
                                      children: List.generate(
                                        list.length > 8 ? 8 : list.length,
                                        (index) {
                                          return GestureDetector(
                                            onTap: () {
                                              print(
                                                  "Category tapped: ID=${list[index].pcatId}, Name=${list[index].pCats}");
                                              Navigator.push(
                                                context,
                                                MaterialPageRoute(
                                                  builder: (context) =>
                                                      ProductList(
                                                    list[index].pcatId ?? "",
                                                    list[index].pCats ??
                                                        "Product List",
                                                  ),
                                                ),
                                              );
                                            },
                                            child: Container(
                                              decoration: BoxDecoration(
                                                color: Colors.white,
                                                borderRadius:
                                                    BorderRadius.circular(12),
                                                boxShadow: [
                                                  BoxShadow(
                                                    color: Colors.black
                                                        .withOpacity(0.06),
                                                    blurRadius: 8,
                                                    offset: Offset(0, 2),
                                                  ),
                                                ],
                                              ),
                                              child: Column(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                children: [
                                                  // Modern Category Icon Container
                                                  Container(
                                                    width: 40,
                                                    height: 40,
                                                    decoration: BoxDecoration(
                                                      gradient: LinearGradient(
                                                        begin:
                                                            Alignment.topLeft,
                                                        end: Alignment
                                                            .bottomRight,
                                                        colors: [
                                                          GroceryAppColors.tela
                                                              .withOpacity(0.1),
                                                          GroceryAppColors
                                                              .telamoredeep
                                                              .withOpacity(0.1),
                                                        ],
                                                      ),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              12),
                                                      border: Border.all(
                                                        color: GroceryAppColors
                                                            .tela
                                                            .withOpacity(0.2),
                                                        width: 1,
                                                      ),
                                                    ),
                                                    child: ClipRRect(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              10),
                                                      child: list[index]
                                                              .img!
                                                              .isEmpty
                                                          ? Container(
                                                              decoration:
                                                                  BoxDecoration(
                                                                gradient:
                                                                    LinearGradient(
                                                                  colors: [
                                                                    GroceryAppColors
                                                                        .tela
                                                                        .withOpacity(
                                                                            0.3),
                                                                    GroceryAppColors
                                                                        .telamoredeep
                                                                        .withOpacity(
                                                                            0.3),
                                                                  ],
                                                                ),
                                                              ),
                                                              child: Icon(
                                                                Icons
                                                                    .category_rounded,
                                                                color: GroceryAppColors
                                                                    .telamoredeep,
                                                                size: 20,
                                                              ),
                                                            )
                                                          : CachedNetworkImage(
                                                              imageUrl:
                                                                  GroceryAppConstant
                                                                          .logo_Image_pcat +
                                                                      list[index]
                                                                          .img!,
                                                              fit: BoxFit.cover,
                                                              placeholder:
                                                                  (context,
                                                                          url) =>
                                                                      Container(
                                                                decoration:
                                                                    BoxDecoration(
                                                                  gradient:
                                                                      LinearGradient(
                                                                    colors: [
                                                                      GroceryAppColors
                                                                          .tela
                                                                          .withOpacity(
                                                                              0.2),
                                                                      GroceryAppColors
                                                                          .telamoredeep
                                                                          .withOpacity(
                                                                              0.2),
                                                                    ],
                                                                  ),
                                                                ),
                                                                child: Center(
                                                                  child:
                                                                      SizedBox(
                                                                    width: 20,
                                                                    height: 20,
                                                                    child:
                                                                        CircularProgressIndicator(
                                                                      color: GroceryAppColors
                                                                          .tela,
                                                                      strokeWidth:
                                                                          2.0,
                                                                    ),
                                                                  ),
                                                                ),
                                                              ),
                                                              errorWidget:
                                                                  (context, url,
                                                                          error) =>
                                                                      Container(
                                                                decoration:
                                                                    BoxDecoration(
                                                                  gradient:
                                                                      LinearGradient(
                                                                    colors: [
                                                                      GroceryAppColors
                                                                          .tela
                                                                          .withOpacity(
                                                                              0.3),
                                                                      GroceryAppColors
                                                                          .telamoredeep
                                                                          .withOpacity(
                                                                              0.3),
                                                                    ],
                                                                  ),
                                                                ),
                                                                child: Icon(
                                                                  Icons
                                                                      .category_rounded,
                                                                  color: GroceryAppColors
                                                                      .telamoredeep,
                                                                  size: 24,
                                                                ),
                                                              ),
                                                            ),
                                                    ),
                                                  ),

                                                  SizedBox(height: 6),

                                                  // Modern Category Text
                                                  Padding(
                                                    padding:
                                                        EdgeInsets.symmetric(
                                                            horizontal: 2),
                                                    child: Text(
                                                      list[index].pCats ?? "",
                                                      maxLines: 2,
                                                      textAlign:
                                                          TextAlign.center,
                                                      overflow:
                                                          TextOverflow.ellipsis,
                                                      style: TextStyle(
                                                        fontWeight:
                                                            FontWeight.w600,
                                                        fontSize: 10,
                                                        color:
                                                            Color(0xFF2E2E2E),
                                                        height: 1.1,
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          );
                                        },
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            )
                          : Container(),
                      // Modern Vendor Section
                      list1.length > 0
                          ? Container(
                              margin: EdgeInsets.only(top: 16),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // Modern Section Header (matching category style)
                                  Container(
                                    padding: EdgeInsets.symmetric(
                                        horizontal: 16, vertical: 12),
                                    decoration: BoxDecoration(
                                      gradient: LinearGradient(
                                        begin: Alignment.centerLeft,
                                        end: Alignment.centerRight,
                                        colors: [
                                          Colors.white,
                                          GroceryAppColors.tela
                                              .withOpacity(0.05),
                                        ],
                                      ),
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              "Shop by Vendor",
                                              style: TextStyle(
                                                color: GroceryAppColors
                                                    .telamoredeep,
                                                fontSize: 18,
                                                fontWeight: FontWeight.bold,
                                                letterSpacing: 0.3,
                                              ),
                                            ),
                                            SizedBox(height: 2),
                                            Text(
                                              "Discover trusted vendors & quality products",
                                              style: TextStyle(
                                                color: GroceryAppColors.tela,
                                                fontSize: 10,
                                                fontWeight: FontWeight.w500,
                                              ),
                                            ),
                                          ],
                                        ),
                                        Container(
                                          padding: EdgeInsets.all(8),
                                          decoration: BoxDecoration(
                                            gradient: LinearGradient(
                                              colors: [
                                                GroceryAppColors.tela,
                                                GroceryAppColors.telamoredeep,
                                              ],
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(12),
                                            boxShadow: [
                                              BoxShadow(
                                                color: GroceryAppColors.tela
                                                    .withOpacity(0.3),
                                                blurRadius: 8,
                                                offset: Offset(0, 4),
                                              ),
                                            ],
                                          ),
                                          child: Icon(
                                            Icons.storefront_outlined,
                                            color: Colors.white,
                                            size: 20,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ), // Modern Vendor Grid with Unique Design
                                  Container(
                                    padding:
                                        EdgeInsets.symmetric(horizontal: 12),
                                    child: GridView.count(
                                      physics: NeverScrollableScrollPhysics(),
                                      shrinkWrap: true,
                                      crossAxisCount: 2,
                                      childAspectRatio: 1.5,
                                      crossAxisSpacing: 8,
                                      mainAxisSpacing: 8,
                                      children: List.generate(
                                        list1.length > 4 ? 4 : list1.length,
                                        (index) {
                                          return GestureDetector(
                                            onTap: () {
                                              Navigator.push(
                                                context,
                                                MaterialPageRoute(
                                                  builder: (context) =>
                                                      Screen2(
                                                    list1[index].pcatId ?? "",
                                                    list1[index].pCats ?? "Products",
                                                  ),
                                                ),
                                              );
                                            },
                                            child: Container(
                                              decoration: BoxDecoration(
                                                gradient: LinearGradient(
                                                  begin: Alignment.topLeft,
                                                  end: Alignment.bottomRight,
                                                  colors: [
                                                    Colors.white,
                                                    Color(0xFFF8F9FA),
                                                  ],
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(20),
                                                border: Border.all(
                                                  color: GroceryAppColors.tela
                                                      .withOpacity(0.1),
                                                  width: 1,
                                                ),
                                                boxShadow: [
                                                  BoxShadow(
                                                    color: Colors.black
                                                        .withOpacity(0.08),
                                                    blurRadius: 12,
                                                    offset: Offset(0, 4),
                                                  ),
                                                ],
                                              ),
                                              child: Column(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                children: [
                                                  // Vendor Icon with Gradient Background
                                                  Container(
                                                    width: 50,
                                                    height: 50,
                                                    decoration: BoxDecoration(
                                                      gradient: LinearGradient(
                                                        begin:
                                                            Alignment.topLeft,
                                                        end: Alignment
                                                            .bottomRight,
                                                        colors: [
                                                          GroceryAppColors.tela
                                                              .withOpacity(
                                                                  0.15),
                                                          GroceryAppColors
                                                              .telamoredeep
                                                              .withOpacity(0.1),
                                                        ],
                                                      ),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              15),
                                                      border: Border.all(
                                                        color: GroceryAppColors
                                                            .tela
                                                            .withOpacity(0.3),
                                                        width: 1.5,
                                                      ),
                                                    ),
                                                    child: ClipRRect(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              13),
                                                      child: list1[index]
                                                              .img!
                                                              .isEmpty
                                                          ? Container(
                                                              decoration:
                                                                  BoxDecoration(
                                                                gradient:
                                                                    LinearGradient(
                                                                  colors: [
                                                                    GroceryAppColors
                                                                        .tela
                                                                        .withOpacity(
                                                                            0.2),
                                                                    GroceryAppColors
                                                                        .telamoredeep
                                                                        .withOpacity(
                                                                            0.3),
                                                                  ],
                                                                ),
                                                              ),
                                                              child: Icon(
                                                                Icons
                                                                    .store_rounded,
                                                                color: GroceryAppColors
                                                                    .telamoredeep,
                                                                size: 24,
                                                              ),
                                                            )
                                                          : CachedNetworkImage(
                                                              imageUrl: GroceryAppConstant
                                                                      .logo_Image_cat +
                                                                  list1[index]
                                                                      .img!,
                                                              fit: BoxFit.cover,
                                                              placeholder:
                                                                  (context,
                                                                          url) =>
                                                                      Container(
                                                                decoration:
                                                                    BoxDecoration(
                                                                  gradient:
                                                                      LinearGradient(
                                                                    colors: [
                                                                      GroceryAppColors
                                                                          .tela
                                                                          .withOpacity(
                                                                              0.1),
                                                                      GroceryAppColors
                                                                          .telamoredeep
                                                                          .withOpacity(
                                                                              0.2),
                                                                    ],
                                                                  ),
                                                                ),
                                                                child: Center(
                                                                  child:
                                                                      SizedBox(
                                                                    width: 24,
                                                                    height: 24,
                                                                    child:
                                                                        CircularProgressIndicator(
                                                                      color: GroceryAppColors
                                                                          .tela,
                                                                      strokeWidth:
                                                                          2.0,
                                                                    ),
                                                                  ),
                                                                ),
                                                              ),
                                                              errorWidget:
                                                                  (context, url,
                                                                          error) =>
                                                                      Container(
                                                                decoration:
                                                                    BoxDecoration(
                                                                  gradient:
                                                                      LinearGradient(
                                                                    colors: [
                                                                      GroceryAppColors
                                                                          .tela
                                                                          .withOpacity(
                                                                              0.2),
                                                                      GroceryAppColors
                                                                          .telamoredeep
                                                                          .withOpacity(
                                                                              0.3),
                                                                    ],
                                                                  ),
                                                                ),
                                                                child: Icon(
                                                                  Icons
                                                                      .store_rounded,
                                                                  color: GroceryAppColors
                                                                      .telamoredeep,
                                                                  size: 24,
                                                                ),
                                                              ),
                                                            ),
                                                    ),
                                                  ),

                                                  SizedBox(height: 8),

                                                  // Vendor Name with Modern Typography
                                                  Padding(
                                                    padding:
                                                        EdgeInsets.symmetric(
                                                            horizontal: 8),
                                                    child: Text(
                                                      list1[index].pCats ?? "",
                                                      maxLines: 2,
                                                      textAlign:
                                                          TextAlign.center,
                                                      overflow:
                                                          TextOverflow.ellipsis,
                                                      style: TextStyle(
                                                        fontWeight:
                                                            FontWeight.w600,
                                                        fontSize: 10,
                                                        color:
                                                            Color(0xFF2E2E2E),
                                                        height: 1.3,
                                                        letterSpacing: 0.2,
                                                      ),
                                                    ),
                                                  ),

                                                  SizedBox(height: 4),

                                                  // Modern Action Indicator
                                                  Container(
                                                    padding:
                                                        EdgeInsets.symmetric(
                                                            horizontal: 8,
                                                            vertical: 2),
                                                    decoration: BoxDecoration(
                                                      gradient: LinearGradient(
                                                        colors: [
                                                          Color(0xFF4CAF50)
                                                              .withOpacity(0.1),
                                                          Color(0xFF2E7D32)
                                                              .withOpacity(
                                                                  0.05),
                                                        ],
                                                      ),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              8),
                                                    ),
                                                    child: Text(
                                                      "Explore",
                                                      style: TextStyle(
                                                        color:
                                                            Color(0xFF2E7D32),
                                                        fontSize: 9,
                                                        fontWeight:
                                                            FontWeight.w600,
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          );
                                        },
                                      ),
                                    ),
                                  ),

                                  SizedBox(height: 20),
                                ],
                              ),
                            )
                          : Container(),
                      // get data (categoires) end
                      sliderlist != null
                          ? sliderlist.length > 0
                              ? Container(
                                  color: GroceryAppColors.white,
                                  height: 170.0,
                                  child: sliderlist != null
                                      ? sliderlist.length > 0
                                          ? PageView.builder(
                                              itemCount: sliderlist.length,
                                              itemBuilder: (ctx, index) {
                                                print('...........' +
                                                    GroceryAppConstant
                                                        .logo_Image_cat);
                                                return Container(
                                                  child: GestureDetector(
                                                    onTap: () {
                                                      if (!sliderlist[index]
                                                          .title!
                                                          .isEmpty) {
                                                        Navigator.push(
                                                          context,
                                                          MaterialPageRoute(
                                                              builder: (context) =>
                                                                  Screen2(
                                                                      sliderlist[index]
                                                                              .title ??
                                                                          "",
                                                                      "")),
                                                        );
                                                      } else if (!sliderlist[
                                                              index]
                                                          .description!
                                                          .isEmpty) {
                                                        Navigator.push(
                                                          context,
                                                          MaterialPageRoute(
                                                              builder: (context) =>
                                                                  ProductDetails1(
                                                                      sliderlist[index]
                                                                              .description ??
                                                                          "")),
                                                        );
//
                                                      }
                                                    },
                                                    child: Container(
                                                        margin: EdgeInsets.only(
                                                            left: 5.0,
                                                            right: 5),
                                                        child: ClipRRect(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .all(Radius
                                                                        .circular(
                                                                            8.0)),
                                                            child:
                                                                CachedNetworkImage(
                                                              width: MediaQuery.of(
                                                                          context)
                                                                      .size
                                                                      .width -
                                                                  30,
                                                              fit: BoxFit.fill,
                                                              imageUrl: GroceryAppConstant
                                                                      .Base_Imageurl +
                                                                  sliderlist[
                                                                          index]
                                                                      .img!,
                                                              placeholder: (context,
                                                                      url) =>
                                                                  Center(
                                                                      child:
                                                                          CircularProgressIndicator()),
                                                              errorWidget: (context,
                                                                      url,
                                                                      error) =>
                                                                  new Icon(Icons
                                                                      .error),
                                                            ))),
                                                  ),
                                                );
                                              },
                                            )
                                          : Center(
                                              child: CircularProgressIndicator(
                                                backgroundColor:
                                                    GroceryAppColors.tela,
                                              ),
                                            )
                                      : Row())
                              : Container()
                          : Container(),
                      // SHOP BY VENDOR Section

                      //  gettopproduct("top","0") trending products start
                      // Featured Products section starts
                      products1.length > 0
                          ? Container(
                              color: GroceryAppColors.white,
                              padding: EdgeInsets.only(bottom: 8),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: <Widget>[
                                  Padding(
                                    padding: EdgeInsets.only(
                                        top: 6.0, left: 6.0, right: 6.0),
                                    child: Text(
                                      "Featured Products", // Changed: Now showing Featured Products in horizontal section
                                      style: TextStyle(
                                          color: GroceryAppColors
                                              .product_title_name,
                                          fontSize: 12,
                                          fontFamily: 'Roboto',
                                          fontWeight: FontWeight.bold),
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(
                                        right: 6.0, top: 6.0, left: 6.0),
                                    child: ElevatedButton(
                                        child: Text('View All',
                                            style: TextStyle(
                                                color: GroceryAppColors.red)),
                                        onPressed: () {
                                          Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                                builder: (context) => ProductList(
                                                    "yes", // Changed: Now points to featured products API
                                                    "Featured Products")), // Changed: Title updated
                                          );
                                        }),
                                  )
                                ],
                              ),
                            )
                          : Container(),
                      topProducts.length > 0
                          ? Container(
                              child: GridView.count(
                                physics: ClampingScrollPhysics(),
                                controller: new ScrollController(
                                    keepScrollOffset: false),
                                shrinkWrap: true,
                                crossAxisCount: 2,
                                childAspectRatio: 0.68,
                                padding: EdgeInsets.only(
                                    top: 6, left: 4, right: 4, bottom: 0),
                                children:
                                    List.generate(topProducts.length, (index) {
                                  return Container(
                                    width:
                                        topProducts[index] != 0 ? 120.0 : 200.0,
                                    margin: EdgeInsets.only(right: 6),
                                    child: Card(
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      elevation: 6,
                                      child: Column(
                                        children: <Widget>[
                                          InkWell(
                                            onTap: () {
                                              // Navigator.push(
                                              //   context,
                                              //   MaterialPageRoute(
                                              //       builder: (context) =>
                                              //           ProductList(
                                              //               "new",
                                              //               GroceryAppConstant
                                              //                   .AProduct_type_Name2)),
                                              // );
                                              print(
                                                  'Navigating to trending product: ${topProducts[index].productName} - ID: ${topProducts[index].productIs}');
                                              Navigator.push(
                                                context,
                                                MaterialPageRoute(
                                                    builder: (context) =>
                                                        ProductDetails(
                                                            topProducts[index],
                                                            key: ValueKey(
                                                                'product_${topProducts[index].productIs}'))),
                                              );
                                            },
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: <Widget>[
                                                SizedBox(
                                                  height: 130,
                                                  width: 130,
                                                  child: ClipRRect(
                                                    borderRadius:
                                                        BorderRadius.only(
                                                      topLeft:
                                                          Radius.circular(10),
                                                      topRight:
                                                          Radius.circular(10),
                                                    ),
                                                    child: CachedNetworkImage(
                                                      fit: BoxFit.contain,
                                                      imageUrl: GroceryAppConstant
                                                              .Product_Imageurl +
                                                          topProducts[index]
                                                              .img!,
                                                      placeholder: (context,
                                                              url) =>
                                                          Center(
                                                              child:
                                                                  CircularProgressIndicator()),
                                                      errorWidget: (context,
                                                              url, error) =>
                                                          new Icon(Icons.error),
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          Container(
                                            height:
                                                65, // Further reduced height
                                            margin: EdgeInsets.only(
                                                left: 5, right: 2, top: 5),
                                            padding: EdgeInsets.only(
                                                left: 3, right: 5),
                                            decoration: BoxDecoration(
                                                color: GroceryAppColors.white,
                                                borderRadius: BorderRadius.only(
                                                  bottomLeft:
                                                      Radius.circular(10),
                                                  bottomRight:
                                                      Radius.circular(10),
                                                )),
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: <Widget>[
                                                Text(
                                                  topProducts[index]
                                                          .productName ??
                                                      "",
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  maxLines: 1,
                                                  style: TextStyle(
                                                      fontSize: 12,
                                                      color: GroceryAppColors
                                                          .black,
                                                      fontWeight:
                                                          FontWeight.bold),
                                                ),
                                                SizedBox(
                                                  height:
                                                      4, // Reduced spacing to prevent overflow
                                                ),
                                                Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Column(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .start,
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        Text(
                                                          '\u{20B9} ${topProducts[index].buyPrice}',
                                                          overflow: TextOverflow
                                                              .ellipsis,
                                                          maxLines: 2,
                                                          style: TextStyle(
                                                              fontSize: 13,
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
                                                                  top: 4.0,
                                                                  bottom: 1),
                                                          child: Text(
                                                              '\u{20B9} ${calDiscount(topProducts[index].buyPrice ?? "", topProducts[index].discount ?? "")}',
                                                              style: TextStyle(
                                                                  color:
                                                                      GroceryAppColors
                                                                          .green,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w700,
                                                                  fontSize:
                                                                      13)),
                                                        ),
                                                      ],
                                                    ),
                                                    InkWell(
                                                      onTap: () async {
                                                        if (GroceryAppConstant
                                                            .isLogin) {
                                                          SharedPreferences
                                                              pref =
                                                              await SharedPreferences
                                                                  .getInstance();
                                                          String mrp_price = calDiscount(
                                                              topProducts[index]
                                                                      .buyPrice ??
                                                                  "",
                                                              topProducts[index]
                                                                      .discount ??
                                                                  "");
                                                          totalmrp =
                                                              double.parse(
                                                                  mrp_price);

                                                          double dicountValue =
                                                              double.parse(topProducts[
                                                                              index]
                                                                          .buyPrice ??
                                                                      "") -
                                                                  totalmrp!;
                                                          String gst_sgst = calGst(
                                                              mrp_price,
                                                              topProducts[index]
                                                                      .sgst ??
                                                                  "");
                                                          String gst_cgst = calGst(
                                                              mrp_price,
                                                              topProducts[index]
                                                                      .cgst ??
                                                                  "");

                                                          String adiscount = calDiscount(
                                                              topProducts[index]
                                                                      .buyPrice ??
                                                                  "",
                                                              topProducts[index]
                                                                          .msrp !=
                                                                      null
                                                                  ? topProducts[
                                                                              index]
                                                                          .msrp ??
                                                                      ""
                                                                  : "0");

                                                          admindiscountprice =
                                                              (double.parse(
                                                                      topProducts[index]
                                                                              .buyPrice ??
                                                                          "") -
                                                                  double.parse(
                                                                      adiscount));

                                                          String color = "";
                                                          String size = "";
                                                          _addToproducts(
                                                              topProducts[index]
                                                                      .productIs ??
                                                                  "",
                                                              topProducts[index]
                                                                      .productName ??
                                                                  "",
                                                              topProducts[index]
                                                                  .img!,
                                                              int.parse(
                                                                  mrp_price),
                                                              int.parse(topProducts[
                                                                          index]
                                                                      .count ??
                                                                  ""),
                                                              color,
                                                              size,
                                                              topProducts[index]
                                                                      .productDescription ??
                                                                  "",
                                                              gst_sgst,
                                                              gst_cgst,
                                                              topProducts[index]
                                                                      .discount ??
                                                                  "",
                                                              dicountValue
                                                                  .toString(),
                                                              topProducts[index]
                                                                      .APMC ??
                                                                  "",
                                                              admindiscountprice
                                                                  .toString(),
                                                              topProducts[index]
                                                                      .buyPrice ??
                                                                  "",
                                                              topProducts[index]
                                                                      .shipping ??
                                                                  "",
                                                              topProducts[index]
                                                                      .quantityInStock ??
                                                                  "");

                                                          setState(() {
                                                            GroceryAppConstant
                                                                .carditemCount++;

                                                            log(GroceryAppConstant
                                                                .carditemCount
                                                                .toString());
                                                            groceryCartItemCount(
                                                                GroceryAppConstant
                                                                    .carditemCount);
                                                            AppConstent.cc++;

                                                            pref.setInt("cc",
                                                                AppConstent.cc);
                                                            // Navigator.of(context).pushAndRemoveUntil(
                                                            //     MaterialPageRoute(
                                                            //       builder: (context) =>
                                                            //           GroceryApp(),
                                                            //     ),
                                                            //     (route) => false);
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
                                                        height: 40,
                                                        width: 40,
                                                        child: Card(
                                                          elevation: 5,
                                                          shape:
                                                              RoundedRectangleBorder(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        5),
                                                          ),
                                                          child: Icon(
                                                            Icons.add,
                                                            color:
                                                                GroceryAppColors
                                                                    .tela,
                                                          ),
                                                        ),
                                                      ),
                                                    )
                                                  ],
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                }),
                              ),
                            )
                          : Container(),
                      //  gettopproduct("top","0") trending products ends

                      //  bannerSlider starts

                      //  bannerSlider ends

                      // Modern Best Deals Section
                      bestProducts != null
                          ? bestProducts.length > 0
                              ? Container(
                                  margin: EdgeInsets.only(top: 20),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      // Modern Section Header (matching category style)
                                      Container(
                                        padding: EdgeInsets.symmetric(
                                            horizontal: 20, vertical: 16),
                                        decoration: BoxDecoration(
                                          gradient: LinearGradient(
                                            begin: Alignment.centerLeft,
                                            end: Alignment.centerRight,
                                            colors: [
                                              Colors.white,
                                              GroceryAppColors.tela
                                                  .withOpacity(0.05),
                                            ],
                                          ),
                                        ),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  "Best Deals",
                                                  style: TextStyle(
                                                    color: GroceryAppColors
                                                        .telamoredeep,
                                                    fontSize: 18,
                                                    fontWeight: FontWeight.bold,
                                                    letterSpacing: 0.3,
                                                  ),
                                                ),
                                                SizedBox(height: 2),
                                                Text(
                                                  "Amazing offers just for you",
                                                  style: TextStyle(
                                                    color:
                                                        GroceryAppColors.tela,
                                                    fontSize: 10,
                                                    fontWeight: FontWeight.w500,
                                                  ),
                                                ),
                                              ],
                                            ),
                                            Row(
                                              children: [
                                                Container(
                                                  padding: EdgeInsets.symmetric(
                                                      horizontal: 8,
                                                      vertical: 4),
                                                  decoration: BoxDecoration(
                                                    gradient: LinearGradient(
                                                      colors: [
                                                        const Color.fromARGB(
                                                            255, 223, 21, 85),
                                                        const Color.fromARGB(
                                                            255, 223, 14, 98),
                                                      ],
                                                    ),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            16),
                                                  ),
                                                  child: GestureDetector(
                                                    onTap: () {
                                                      Navigator.push(
                                                        context,
                                                        MaterialPageRoute(
                                                          builder: (context) =>
                                                              ProductList(
                                                                  "best",
                                                                  "Best Deals"),
                                                        ),
                                                      );
                                                    },
                                                    child: Text(
                                                      'View All',
                                                      style: TextStyle(
                                                        color: Colors.white,
                                                        fontSize: 10,
                                                        fontWeight:
                                                            FontWeight.w600,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                                SizedBox(width: 6),
                                                Container(
                                                  padding: EdgeInsets.all(6),
                                                  decoration: BoxDecoration(
                                                    gradient: LinearGradient(
                                                      colors: [
                                                        const Color.fromARGB(
                                                            255, 241, 15, 82),
                                                        const Color.fromARGB(
                                                            255, 236, 20, 78),
                                                      ],
                                                    ),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            10),
                                                    boxShadow: [
                                                      BoxShadow(
                                                        color: GroceryAppColors
                                                            .tela
                                                            .withOpacity(0.3),
                                                        blurRadius: 6,
                                                        offset: Offset(0, 4),
                                                      ),
                                                    ],
                                                  ),
                                                  child: Icon(
                                                    Icons.local_offer_outlined,
                                                    color: Colors.white,
                                                    size: 16,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),

                                      // Modern Best Deals Grid
                                      Container(
                                        padding: EdgeInsets.all(8),
                                        decoration: BoxDecoration(
                                          color: Colors.white,
                                          boxShadow: [
                                            BoxShadow(
                                              color: Colors.black
                                                  .withOpacity(0.05),
                                              blurRadius: 10,
                                              offset: Offset(0, 2),
                                            ),
                                          ],
                                        ),
                                        child: GridView.count(
                                          physics:
                                              NeverScrollableScrollPhysics(),
                                          shrinkWrap: true,
                                          crossAxisCount: 2,
                                          childAspectRatio: 0.68,
                                          crossAxisSpacing: 12,
                                          mainAxisSpacing: 12,
                                          children: List.generate(
                                            bestProducts.length > 6
                                                ? 6
                                                : bestProducts.length,
                                            (index) {
                                              return GestureDetector(
                                                onTap: () {
                                                  Navigator.push(
                                                    context,
                                                    MaterialPageRoute(
                                                      builder: (context) =>
                                                          ProductDetails(
                                                              bestProducts[
                                                                  index]),
                                                    ),
                                                  );
                                                },
                                                child: Container(
                                                  decoration: BoxDecoration(
                                                    color: Colors.white,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            20),
                                                    border: Border.all(
                                                      color: GroceryAppColors
                                                          .tela
                                                          .withOpacity(0.15),
                                                      width: 1,
                                                    ),
                                                    boxShadow: [
                                                      BoxShadow(
                                                        color: GroceryAppColors
                                                            .tela
                                                            .withOpacity(0.15),
                                                        blurRadius: 15,
                                                        offset: Offset(0, 8),
                                                      ),
                                                    ],
                                                  ),
                                                  child: Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      // Product Image with Gradient Overlay
                                                      Expanded(
                                                        flex: 3,
                                                        child: Container(
                                                          decoration:
                                                              BoxDecoration(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .only(
                                                              topLeft: Radius
                                                                  .circular(23),
                                                              topRight: Radius
                                                                  .circular(6),
                                                            ),
                                                          ),
                                                          child: Stack(
                                                            children: [
                                                              ClipRRect(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .only(
                                                                  topLeft: Radius
                                                                      .circular(
                                                                          23),
                                                                  topRight: Radius
                                                                      .circular(
                                                                          6),
                                                                ),
                                                                child:
                                                                    Container(
                                                                  width: double
                                                                      .infinity,
                                                                  decoration:
                                                                      BoxDecoration(
                                                                    gradient:
                                                                        LinearGradient(
                                                                      begin: Alignment
                                                                          .topCenter,
                                                                      end: Alignment
                                                                          .bottomCenter,
                                                                      colors: [
                                                                        Colors
                                                                            .transparent,
                                                                        GroceryAppColors
                                                                            .tela
                                                                            .withOpacity(0.05),
                                                                      ],
                                                                    ),
                                                                  ),
                                                                  child:
                                                                      CachedNetworkImage(
                                                                    width: double
                                                                        .infinity,
                                                                    fit: BoxFit
                                                                        .cover,
                                                                    imageUrl: GroceryAppConstant
                                                                            .Product_Imageurl +
                                                                        (bestProducts[index].img ??
                                                                            ""),
                                                                    placeholder:
                                                                        (context,
                                                                                url) =>
                                                                            Container(
                                                                      decoration:
                                                                          BoxDecoration(
                                                                        gradient:
                                                                            LinearGradient(
                                                                          colors: [
                                                                            const Color.fromARGB(255, 201, 4, 50).withOpacity(0.1),
                                                                            const Color.fromARGB(255, 199, 6, 70).withOpacity(0.2),
                                                                          ],
                                                                        ),
                                                                      ),
                                                                      child:
                                                                          Center(
                                                                        child:
                                                                            CircularProgressIndicator(
                                                                          color:
                                                                              GroceryAppColors.tela,
                                                                          strokeWidth:
                                                                              2.0,
                                                                        ),
                                                                      ),
                                                                    ),
                                                                    errorWidget: (context,
                                                                            url,
                                                                            error) =>
                                                                        Container(
                                                                      decoration:
                                                                          BoxDecoration(
                                                                        gradient:
                                                                            LinearGradient(
                                                                          colors: [
                                                                            const Color.fromARGB(255, 245, 9, 84).withOpacity(0.1),
                                                                            const Color.fromARGB(255, 229, 19, 44).withOpacity(0.2),
                                                                          ],
                                                                        ),
                                                                      ),
                                                                      child:
                                                                          Icon(
                                                                        Icons
                                                                            .image_not_supported_outlined,
                                                                        color: GroceryAppColors
                                                                            .telamoredeep,
                                                                        size:
                                                                            32,
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ),
                                                              ),
                                                              // Discount Badge
                                                              Positioned(
                                                                top: 8,
                                                                right: 8,
                                                                child:
                                                                    Container(
                                                                  padding: EdgeInsets
                                                                      .symmetric(
                                                                          horizontal:
                                                                              10,
                                                                          vertical:
                                                                              6),
                                                                  decoration:
                                                                      BoxDecoration(
                                                                    gradient:
                                                                        LinearGradient(
                                                                      colors: [
                                                                        const Color
                                                                            .fromARGB(
                                                                            255,
                                                                            219,
                                                                            14,
                                                                            89),
                                                                        const Color
                                                                            .fromARGB(
                                                                            255,
                                                                            222,
                                                                            11,
                                                                            77),
                                                                      ],
                                                                    ),
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                            20),
                                                                    boxShadow: [
                                                                      BoxShadow(
                                                                        color: GroceryAppColors
                                                                            .tela
                                                                            .withOpacity(0.4),
                                                                        blurRadius:
                                                                            8,
                                                                        offset: Offset(
                                                                            0,
                                                                            4),
                                                                      ),
                                                                    ],
                                                                  ),
                                                                  child: Text(
                                                                    '${bestProducts[index].discount ?? "0"}% OFF',
                                                                    style:
                                                                        TextStyle(
                                                                      color: Colors
                                                                          .white,
                                                                      fontSize:
                                                                          11,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .bold,
                                                                      letterSpacing:
                                                                          0.5,
                                                                    ),
                                                                  ),
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                      ),

                                                      // Product Details
                                                      Expanded(
                                                        flex: 2,
                                                        child: Padding(
                                                          padding:
                                                              EdgeInsets.all(
                                                                  12),
                                                          child: Column(
                                                            crossAxisAlignment:
                                                                CrossAxisAlignment
                                                                    .start,
                                                            children: [
                                                              // Product Name
                                                              Text(
                                                                bestProducts[
                                                                            index]
                                                                        .productName ??
                                                                    "",
                                                                maxLines: 2,
                                                                overflow:
                                                                    TextOverflow
                                                                        .ellipsis,
                                                                style:
                                                                    TextStyle(
                                                                  fontSize: 13,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600,
                                                                  color: Color(
                                                                      0xFF2E2E2E),
                                                                  height: 1.3,
                                                                  letterSpacing:
                                                                      0.2,
                                                                ),
                                                              ),

                                                              Spacer(),

                                                              // Price & Cart Section
                                                              Row(
                                                                mainAxisAlignment:
                                                                    MainAxisAlignment
                                                                        .spaceBetween,
                                                                crossAxisAlignment:
                                                                    CrossAxisAlignment
                                                                        .center,
                                                                children: [
                                                                  // Price Column
                                                                  Expanded(
                                                                    child:
                                                                        Column(
                                                                      crossAxisAlignment:
                                                                          CrossAxisAlignment
                                                                              .start,
                                                                      mainAxisSize:
                                                                          MainAxisSize
                                                                              .min,
                                                                      children: [
                                                                        Text(
                                                                          '\u{20B9}${bestProducts[index].buyPrice ?? ""}',
                                                                          style:
                                                                              TextStyle(
                                                                            fontSize:
                                                                                11,
                                                                            color:
                                                                                Colors.grey[400],
                                                                            decoration:
                                                                                TextDecoration.lineThrough,
                                                                            decorationColor:
                                                                                Colors.grey[400],
                                                                          ),
                                                                        ),
                                                                        SizedBox(
                                                                            height:
                                                                                2),
                                                                        Text(
                                                                          '\u{20B9}${calDiscount(bestProducts[index].buyPrice ?? "", bestProducts[index].discount ?? "")}',
                                                                          style:
                                                                              TextStyle(
                                                                            fontSize:
                                                                                15,
                                                                            fontWeight:
                                                                                FontWeight.bold,
                                                                            color:
                                                                                Color(0xFFE91E63),
                                                                            letterSpacing:
                                                                                0.3,
                                                                          ),
                                                                        ),
                                                                      ],
                                                                    ),
                                                                  ),

                                                                  // Compact Cart Button
                                                                  InkWell(
                                                                    onTap:
                                                                        () async {
                                                                      if (GroceryAppConstant
                                                                          .isLogin) {
                                                                        SharedPreferences
                                                                            pref =
                                                                            await SharedPreferences.getInstance();

                                                                        String mrp_price = calDiscount(
                                                                            bestProducts[index].buyPrice ??
                                                                                "",
                                                                            bestProducts[index].discount ??
                                                                                "");
                                                                        totalmrp =
                                                                            double.parse(mrp_price);

                                                                        double
                                                                            dicountValue =
                                                                            double.parse(bestProducts[index].buyPrice ?? "") -
                                                                                totalmrp!;

                                                                        String gst_sgst = calGst(
                                                                            mrp_price,
                                                                            bestProducts[index].sgst ??
                                                                                "");
                                                                        String gst_cgst = calGst(
                                                                            mrp_price,
                                                                            bestProducts[index].cgst ??
                                                                                "");

                                                                        String adiscount = calDiscount(
                                                                            bestProducts[index].buyPrice ??
                                                                                "",
                                                                            bestProducts[index].msrp != null
                                                                                ? bestProducts[index].msrp ?? ""
                                                                                : "0");

                                                                        admindiscountprice =
                                                                            (double.parse(bestProducts[index].buyPrice ?? "") -
                                                                                double.parse(adiscount));

                                                                        String
                                                                            color =
                                                                            "";
                                                                        String
                                                                            size =
                                                                            "";

                                                                        _addToproducts(
                                                                            bestProducts[index].productIs ??
                                                                                "",
                                                                            bestProducts[index].productName ??
                                                                                "",
                                                                            bestProducts[index]
                                                                                .img!,
                                                                            int.parse(
                                                                                mrp_price),
                                                                            int.parse(bestProducts[index].count ??
                                                                                ""),
                                                                            color,
                                                                            size,
                                                                            bestProducts[index].productDescription ??
                                                                                "",
                                                                            gst_sgst,
                                                                            gst_cgst,
                                                                            bestProducts[index].discount ??
                                                                                "",
                                                                            dicountValue
                                                                                .toString(),
                                                                            bestProducts[index].APMC ??
                                                                                "",
                                                                            admindiscountprice
                                                                                .toString(),
                                                                            bestProducts[index].buyPrice ??
                                                                                "",
                                                                            bestProducts[index].shipping ??
                                                                                "",
                                                                            bestProducts[index].quantityInStock ??
                                                                                "");

                                                                        setState(
                                                                            () {
                                                                          GroceryAppConstant
                                                                              .carditemCount++;
                                                                          log(GroceryAppConstant
                                                                              .carditemCount
                                                                              .toString());
                                                                          groceryCartItemCount(
                                                                              GroceryAppConstant.carditemCount);
                                                                          AppConstent
                                                                              .cc++;
                                                                          pref.setInt(
                                                                              "cc",
                                                                              AppConstent.cc);
                                                                        });

                                                                        Navigator
                                                                            .push(
                                                                          context,
                                                                          MaterialPageRoute(
                                                                            builder: (context) =>
                                                                                WishList(),
                                                                          ),
                                                                        );
                                                                      } else {
                                                                        Navigator
                                                                            .push(
                                                                          context,
                                                                          MaterialPageRoute(
                                                                            builder: (context) =>
                                                                                SignInPage(),
                                                                          ),
                                                                        );
                                                                      }
                                                                    },
                                                                    child:
                                                                        Container(
                                                                      padding:
                                                                          EdgeInsets.all(
                                                                              10),
                                                                      decoration:
                                                                          BoxDecoration(
                                                                        color: Color(
                                                                            0xFFE91E63),
                                                                        borderRadius:
                                                                            BorderRadius.circular(12),
                                                                        boxShadow: [
                                                                          BoxShadow(
                                                                            color:
                                                                                Color(0xFFE91E63).withOpacity(0.4),
                                                                            blurRadius:
                                                                                8,
                                                                            offset:
                                                                                Offset(0, 4),
                                                                          ),
                                                                        ],
                                                                      ),
                                                                      child:
                                                                          Icon(
                                                                        Icons
                                                                            .add_shopping_cart_rounded,
                                                                        color: Colors
                                                                            .white,
                                                                        size:
                                                                            16,
                                                                      ),
                                                                    ),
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
                                              );
                                            },
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                )
                              : Container()
                          : Container(),
                      // gettopproducts("best""0")best deals ends

                      // Modern Deals of the Day Section
                      topProducts1 != null
                          ? topProducts1.length > 0
                              ? Container(
                                  margin: EdgeInsets.only(top: 20),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      // Modern Section Header (matching Best Deals style)
                                      Container(
                                        padding: EdgeInsets.symmetric(
                                            horizontal: 20, vertical: 16),
                                        decoration: BoxDecoration(
                                          gradient: LinearGradient(
                                            begin: Alignment.centerLeft,
                                            end: Alignment.centerRight,
                                            colors: [
                                              Colors.white,
                                              GroceryAppColors.tela
                                                  .withOpacity(0.05),
                                            ],
                                          ),
                                        ),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  "Deals of the Day",
                                                  style: TextStyle(
                                                    color: GroceryAppColors
                                                        .telamoredeep,
                                                    fontSize: 18,
                                                    fontWeight: FontWeight.bold,
                                                    letterSpacing: 0.3,
                                                  ),
                                                ),
                                                SizedBox(height: 2),
                                                Text(
                                                  "Limited time offers just for today",
                                                  style: TextStyle(
                                                    color:
                                                        GroceryAppColors.tela,
                                                    fontSize: 10,
                                                    fontWeight: FontWeight.w500,
                                                  ),
                                                ),
                                              ],
                                            ),
                                            Row(
                                              children: [
                                                Container(
                                                  padding: EdgeInsets.symmetric(
                                                      horizontal: 8,
                                                      vertical: 4),
                                                  decoration: BoxDecoration(
                                                    gradient: LinearGradient(
                                                      colors: [
                                                        const Color.fromARGB(
                                                            255, 223, 20, 98),
                                                        const Color.fromARGB(
                                                            255, 225, 12, 76),
                                                      ],
                                                    ),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            16),
                                                  ),
                                                  child: GestureDetector(
                                                    onTap: () {
                                                      Navigator.push(
                                                        context,
                                                        MaterialPageRoute(
                                                          builder: (context) =>
                                                              ProductList("day",
                                                                  "Deals of the day"),
                                                        ),
                                                      );
                                                    },
                                                    child: Text(
                                                      'View All',
                                                      style: TextStyle(
                                                        color: Colors.white,
                                                        fontSize: 10,
                                                        fontWeight:
                                                            FontWeight.w600,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                                SizedBox(width: 6),
                                                Container(
                                                  padding: EdgeInsets.all(6),
                                                  decoration: BoxDecoration(
                                                    gradient: LinearGradient(
                                                      colors: [
                                                        const Color.fromARGB(
                                                            255, 169, 5, 59),
                                                        const Color.fromARGB(
                                                            255, 225, 12, 76),
                                                      ],
                                                    ),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            10),
                                                    boxShadow: [
                                                      BoxShadow(
                                                        color: GroceryAppColors
                                                            .tela
                                                            .withOpacity(0.3),
                                                        blurRadius: 6,
                                                        offset: Offset(0, 3),
                                                      ),
                                                    ],
                                                  ),
                                                  child: Icon(
                                                    Icons.schedule_outlined,
                                                    color: Colors.white,
                                                    size: 16,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),

                                      // Modern Deals Grid with Pink Theme
                                      Container(
                                        padding: EdgeInsets.all(8),
                                        decoration: BoxDecoration(
                                          color: Colors.white,
                                          boxShadow: [
                                            BoxShadow(
                                              color: Colors.black
                                                  .withOpacity(0.05),
                                              blurRadius: 10,
                                              offset: Offset(0, 2),
                                            ),
                                          ],
                                        ),
                                        child: GridView.count(
                                          physics:
                                              NeverScrollableScrollPhysics(),
                                          shrinkWrap: true,
                                          crossAxisCount: 2,
                                          childAspectRatio: 0.68,
                                          crossAxisSpacing: 12,
                                          mainAxisSpacing: 12,
                                          children: List.generate(
                                            topProducts1.length > 6
                                                ? 6
                                                : topProducts1.length,
                                            (index) {
                                              return GestureDetector(
                                                onTap: () {
                                                  Navigator.push(
                                                    context,
                                                    MaterialPageRoute(
                                                      builder: (context) =>
                                                          ProductDetails(
                                                              topProducts1[
                                                                  index]),
                                                    ),
                                                  );
                                                },
                                                child: Container(
                                                  decoration: BoxDecoration(
                                                    color: Colors.white,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            20),
                                                    border: Border.all(
                                                      color: GroceryAppColors
                                                          .tela
                                                          .withOpacity(0.15),
                                                      width: 1,
                                                    ),
                                                    boxShadow: [
                                                      BoxShadow(
                                                        color: GroceryAppColors
                                                            .tela
                                                            .withOpacity(0.15),
                                                        blurRadius: 15,
                                                        offset: Offset(0, 8),
                                                      ),
                                                    ],
                                                  ),
                                                  child: Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      // Product Image with Gradient Overlay and Timer
                                                      Expanded(
                                                        flex: 3,
                                                        child: Container(
                                                          decoration:
                                                              BoxDecoration(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .only(
                                                              topLeft: Radius
                                                                  .circular(23),
                                                              topRight: Radius
                                                                  .circular(6),
                                                            ),
                                                          ),
                                                          child: Stack(
                                                            children: [
                                                              ClipRRect(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .only(
                                                                  topLeft: Radius
                                                                      .circular(
                                                                          23),
                                                                  topRight: Radius
                                                                      .circular(
                                                                          6),
                                                                ),
                                                                child:
                                                                    Container(
                                                                  width: double
                                                                      .infinity,
                                                                  decoration:
                                                                      BoxDecoration(
                                                                    gradient:
                                                                        LinearGradient(
                                                                      begin: Alignment
                                                                          .topCenter,
                                                                      end: Alignment
                                                                          .bottomCenter,
                                                                      colors: [
                                                                        Color(0xFF4CAF50)
                                                                            .withOpacity(0.1),
                                                                        const Color
                                                                            .fromARGB(
                                                                            0,
                                                                            3,
                                                                            0,
                                                                            0),
                                                                      ],
                                                                    ),
                                                                  ),
                                                                  child:
                                                                      CachedNetworkImage(
                                                                    fit: BoxFit
                                                                        .cover,
                                                                    imageUrl: GroceryAppConstant
                                                                            .Product_Imageurl +
                                                                        (topProducts1[index].img ??
                                                                            ""),
                                                                    placeholder:
                                                                        (context,
                                                                                url) =>
                                                                            Container(
                                                                      decoration:
                                                                          BoxDecoration(
                                                                        gradient:
                                                                            LinearGradient(
                                                                          colors: [
                                                                            Color(0xFF4CAF50).withOpacity(0.2),
                                                                            Color(0xFF2E7D32).withOpacity(0.3),
                                                                          ],
                                                                        ),
                                                                      ),
                                                                      child:
                                                                          Center(
                                                                        child:
                                                                            CircularProgressIndicator(
                                                                          color:
                                                                              Color(0xFF4CAF50),
                                                                          strokeWidth:
                                                                              2.0,
                                                                        ),
                                                                      ),
                                                                    ),
                                                                    errorWidget: (context,
                                                                            url,
                                                                            error) =>
                                                                        Container(
                                                                      decoration:
                                                                          BoxDecoration(
                                                                        gradient:
                                                                            LinearGradient(
                                                                          colors: [
                                                                            Color(0xFF4CAF50).withOpacity(0.2),
                                                                            Color(0xFF2E7D32).withOpacity(0.3),
                                                                          ],
                                                                        ),
                                                                      ),
                                                                      child:
                                                                          Icon(
                                                                        Icons
                                                                            .image_not_supported_outlined,
                                                                        color: Color(
                                                                            0xFF2E7D32),
                                                                        size:
                                                                            32,
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ),
                                                              ),
                                                              // Timer Badge
                                                              Positioned(
                                                                top: 12,
                                                                left: 12,
                                                                child:
                                                                    Container(
                                                                  padding: EdgeInsets
                                                                      .symmetric(
                                                                          horizontal:
                                                                              8,
                                                                          vertical:
                                                                              4),
                                                                  decoration:
                                                                      BoxDecoration(
                                                                    gradient:
                                                                        LinearGradient(
                                                                      colors: [
                                                                        Color.fromARGB(
                                                                            255,
                                                                            11,
                                                                            161,
                                                                            231),
                                                                        Color.fromARGB(
                                                                            255,
                                                                            27,
                                                                            200,
                                                                            230),
                                                                      ],
                                                                    ),
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                            15),
                                                                    boxShadow: [
                                                                      BoxShadow(
                                                                        color: Colors
                                                                            .black
                                                                            .withOpacity(0.2),
                                                                        blurRadius:
                                                                            6,
                                                                        offset: Offset(
                                                                            0,
                                                                            2),
                                                                      ),
                                                                    ],
                                                                  ),
                                                                  child: Row(
                                                                    mainAxisSize:
                                                                        MainAxisSize
                                                                            .min,
                                                                    children: [
                                                                      Icon(
                                                                        Icons
                                                                            .access_time,
                                                                        color: Colors
                                                                            .white,
                                                                        size:
                                                                            12,
                                                                      ),
                                                                      SizedBox(
                                                                          width:
                                                                              4),
                                                                      Text(
                                                                        '24h',
                                                                        style:
                                                                            TextStyle(
                                                                          color:
                                                                              Colors.white,
                                                                          fontSize:
                                                                              10,
                                                                          fontWeight:
                                                                              FontWeight.bold,
                                                                        ),
                                                                      ),
                                                                    ],
                                                                  ),
                                                                ),
                                                              ),
                                                              // Discount Badge
                                                              Positioned(
                                                                top: 8,
                                                                right: 8,
                                                                child:
                                                                    Container(
                                                                  padding: EdgeInsets
                                                                      .symmetric(
                                                                          horizontal:
                                                                              6,
                                                                          vertical:
                                                                              3),
                                                                  decoration:
                                                                      BoxDecoration(
                                                                    gradient:
                                                                        LinearGradient(
                                                                      colors: [
                                                                        Color(
                                                                            0xFFE91E63),
                                                                        Color(
                                                                            0xFFAD1457),
                                                                      ],
                                                                    ),
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                            10),
                                                                  ),
                                                                  child: Text(
                                                                    '${topProducts1[index].discount ?? "0"}%',
                                                                    style:
                                                                        TextStyle(
                                                                      color: Colors
                                                                          .white,
                                                                      fontSize:
                                                                          10,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .bold,
                                                                    ),
                                                                  ),
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                      ),

                                                      // Product Details with Modern Layout
                                                      Expanded(
                                                        flex: 2,
                                                        child: Padding(
                                                          padding:
                                                              EdgeInsets.all(8),
                                                          child: Column(
                                                            crossAxisAlignment:
                                                                CrossAxisAlignment
                                                                    .start,
                                                            children: [
                                                              // Product Name
                                                              Text(
                                                                topProducts1[
                                                                            index]
                                                                        .productName ??
                                                                    "",
                                                                maxLines: 2,
                                                                overflow:
                                                                    TextOverflow
                                                                        .ellipsis,
                                                                style:
                                                                    TextStyle(
                                                                  fontSize: 10,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600,
                                                                  color: Color(
                                                                      0xFF2E2E2E),
                                                                  height: 1.3,
                                                                  letterSpacing:
                                                                      0.2,
                                                                ),
                                                              ),

                                                              Spacer(),

                                                              // Price & Cart Section
                                                              Row(
                                                                mainAxisAlignment:
                                                                    MainAxisAlignment
                                                                        .spaceBetween,
                                                                crossAxisAlignment:
                                                                    CrossAxisAlignment
                                                                        .center,
                                                                children: [
                                                                  Expanded(
                                                                    child:
                                                                        Column(
                                                                      crossAxisAlignment:
                                                                          CrossAxisAlignment
                                                                              .start,
                                                                      mainAxisSize:
                                                                          MainAxisSize
                                                                              .min,
                                                                      children: [
                                                                        Text(
                                                                          '\u{20B9}${topProducts1[index].buyPrice ?? ""}',
                                                                          style:
                                                                              TextStyle(
                                                                            fontSize:
                                                                                13,
                                                                            color:
                                                                                Colors.grey[500],
                                                                            decoration:
                                                                                TextDecoration.lineThrough,
                                                                            decorationColor:
                                                                                Colors.grey[500],
                                                                          ),
                                                                        ),
                                                                        SizedBox(
                                                                            height:
                                                                                2),
                                                                        Text(
                                                                          '\u{20B9}${calDiscount(topProducts1[index].buyPrice ?? "", topProducts1[index].discount ?? "")}',
                                                                          style:
                                                                              TextStyle(
                                                                            fontSize:
                                                                                15,
                                                                            fontWeight:
                                                                                FontWeight.bold,
                                                                            color:
                                                                                GroceryAppColors.telamoredeep,
                                                                            letterSpacing:
                                                                                0.3,
                                                                          ),
                                                                        ),
                                                                      ],
                                                                    ),
                                                                  ),
                                                                  InkWell(
                                                                    onTap:
                                                                        () async {
                                                                      if (GroceryAppConstant
                                                                          .isLogin) {
                                                                        SharedPreferences
                                                                            pref =
                                                                            await SharedPreferences.getInstance();

                                                                        String mrp_price = calDiscount(
                                                                            topProducts1[index].buyPrice ??
                                                                                "",
                                                                            topProducts1[index].discount ??
                                                                                "");
                                                                        totalmrp =
                                                                            double.parse(mrp_price);

                                                                        double
                                                                            dicountValue =
                                                                            double.parse(topProducts1[index].buyPrice ?? "") -
                                                                                totalmrp!;

                                                                        String gst_sgst = calGst(
                                                                            mrp_price,
                                                                            topProducts1[index].sgst ??
                                                                                "");
                                                                        String gst_cgst = calGst(
                                                                            mrp_price,
                                                                            topProducts1[index].cgst ??
                                                                                "");

                                                                        String adiscount = calDiscount(
                                                                            topProducts1[index].buyPrice ??
                                                                                "",
                                                                            topProducts1[index].msrp != null
                                                                                ? topProducts1[index].msrp ?? ""
                                                                                : "0");

                                                                        admindiscountprice =
                                                                            (double.parse(topProducts1[index].buyPrice ?? "") -
                                                                                double.parse(adiscount));

                                                                        String
                                                                            color =
                                                                            "";
                                                                        String
                                                                            size =
                                                                            "";

                                                                        _addToproducts(
                                                                            topProducts1[index].productIs ??
                                                                                "",
                                                                            topProducts1[index].productName ??
                                                                                "",
                                                                            topProducts1[index]
                                                                                .img!,
                                                                            int.parse(
                                                                                mrp_price),
                                                                            int.parse(topProducts1[index].count ??
                                                                                ""),
                                                                            color,
                                                                            size,
                                                                            topProducts1[index].productDescription ??
                                                                                "",
                                                                            gst_sgst,
                                                                            gst_cgst,
                                                                            topProducts1[index].discount ??
                                                                                "",
                                                                            dicountValue
                                                                                .toString(),
                                                                            topProducts1[index].APMC ??
                                                                                "",
                                                                            admindiscountprice
                                                                                .toString(),
                                                                            topProducts1[index].buyPrice ??
                                                                                "",
                                                                            topProducts1[index].shipping ??
                                                                                "",
                                                                            topProducts1[index].quantityInStock ??
                                                                                "");

                                                                        setState(
                                                                            () {
                                                                          GroceryAppConstant
                                                                              .carditemCount++;
                                                                          log(GroceryAppConstant
                                                                              .carditemCount
                                                                              .toString());
                                                                          groceryCartItemCount(
                                                                              GroceryAppConstant.carditemCount);
                                                                          AppConstent
                                                                              .cc++;
                                                                          pref.setInt(
                                                                              "cc",
                                                                              AppConstent.cc);
                                                                        });

                                                                        Navigator
                                                                            .push(
                                                                          context,
                                                                          MaterialPageRoute(
                                                                            builder: (context) =>
                                                                                WishList(),
                                                                          ),
                                                                        );
                                                                      } else {
                                                                        Navigator
                                                                            .push(
                                                                          context,
                                                                          MaterialPageRoute(
                                                                            builder: (context) =>
                                                                                SignInPage(),
                                                                          ),
                                                                        );
                                                                      }
                                                                    },
                                                                    child:
                                                                        Container(
                                                                      padding:
                                                                          EdgeInsets.all(
                                                                              8),
                                                                      decoration:
                                                                          BoxDecoration(
                                                                        color: Color(
                                                                            0xFFE91E63),
                                                                        borderRadius:
                                                                            BorderRadius.circular(10),
                                                                        boxShadow: [
                                                                          BoxShadow(
                                                                            color:
                                                                                Color(0xFFE91E63).withOpacity(0.3),
                                                                            blurRadius:
                                                                                6,
                                                                            offset:
                                                                                Offset(0, 3),
                                                                          ),
                                                                        ],
                                                                      ),
                                                                      child:
                                                                          Icon(
                                                                        Icons
                                                                            .add_shopping_cart_rounded,
                                                                        color: Colors
                                                                            .white,
                                                                        size:
                                                                            14,
                                                                      ),
                                                                    ),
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
                                              );
                                            },
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                )
                              : Container()
                          : Container(),
                      //  gettopproduct("day","0")  deals of the day ends

                      // Modern Featured Products Section
                      products1.length > 0
                          ? Container(
                              margin: EdgeInsets.only(top: 16),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // Modern Section Header (matching other sections style)
                                  Container(
                                    padding: EdgeInsets.symmetric(
                                        horizontal: 16, vertical: 12),
                                    decoration: BoxDecoration(
                                      gradient: LinearGradient(
                                        begin: Alignment.centerLeft,
                                        end: Alignment.centerRight,
                                        colors: [
                                          Colors.white,
                                          GroceryAppColors.tela
                                              .withOpacity(0.05),
                                        ],
                                      ),
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              "Featured Products",
                                              style: TextStyle(
                                                color: GroceryAppColors
                                                    .telamoredeep,
                                                fontSize: 18,
                                                fontWeight: FontWeight.bold,
                                                letterSpacing: 0.3,
                                              ),
                                            ),
                                            SizedBox(height: 2),
                                            Text(
                                              "Handpicked products just for you",
                                              style: TextStyle(
                                                color: GroceryAppColors.tela,
                                                fontSize: 10,
                                                fontWeight: FontWeight.w500,
                                              ),
                                            ),
                                          ],
                                        ),
                                        Row(
                                          children: [
                                            Container(
                                              padding: EdgeInsets.symmetric(
                                                  horizontal: 12, vertical: 6),
                                              decoration: BoxDecoration(
                                                gradient: LinearGradient(
                                                  colors: [
                                                    const Color.fromARGB(
                                                        255, 234, 19, 87),
                                                    const Color.fromARGB(
                                                        255, 232, 29, 127),
                                                  ],
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(20),
                                              ),
                                              child: GestureDetector(
                                                onTap: () {
                                                  Navigator.push(
                                                    context,
                                                    MaterialPageRoute(
                                                      builder: (context) =>
                                                          ProductList("yes",
                                                              "Featured Products"),
                                                    ),
                                                  );
                                                },
                                                child: Text(
                                                  'View All',
                                                  style: TextStyle(
                                                    color: Colors.white,
                                                    fontSize: 12,
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                                ),
                                              ),
                                            ),
                                            SizedBox(width: 8),
                                            Container(
                                              padding: EdgeInsets.all(8),
                                              decoration: BoxDecoration(
                                                gradient: LinearGradient(
                                                  colors: [
                                                    const Color.fromARGB(
                                                        255, 229, 27, 111),
                                                    const Color.fromARGB(
                                                        255, 252, 14, 73),
                                                  ],
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(12),
                                                boxShadow: [
                                                  BoxShadow(
                                                    color: GroceryAppColors.tela
                                                        .withOpacity(0.3),
                                                    blurRadius: 8,
                                                    offset: Offset(0, 4),
                                                  ),
                                                ],
                                              ),
                                              child: Icon(
                                                Icons.star_outline,
                                                color: Colors.white,
                                                size: 20,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),

                                  // Modern Featured Products Grid
                                  Container(
                                    padding: EdgeInsets.all(8),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.black.withOpacity(0.03),
                                          blurRadius: 6,
                                          offset: Offset(0, 1),
                                        ),
                                      ],
                                    ),
                                    child: GridView.count(
                                      physics: NeverScrollableScrollPhysics(),
                                      shrinkWrap: true,
                                      crossAxisCount: 2,
                                      childAspectRatio: 0.9,
                                      crossAxisSpacing: 8,
                                      mainAxisSpacing: 8,
                                      children: List.generate(
                                        products1.length > 6
                                            ? 6
                                            : products1.length,
                                        (index) {
                                          return GestureDetector(
                                            onTap: () {
                                              Navigator.push(
                                                context,
                                                MaterialPageRoute(
                                                  builder: (context) =>
                                                      ProductDetails(
                                                          products1[index]),
                                                ),
                                              );
                                            },
                                            child: Container(
                                              decoration: BoxDecoration(
                                                color: Colors.white,
                                                borderRadius:
                                                    BorderRadius.circular(18),
                                                border: Border.all(
                                                  color: GroceryAppColors.tela
                                                      .withOpacity(0.15),
                                                  width: 1.5,
                                                ),
                                                boxShadow: [
                                                  BoxShadow(
                                                    color: GroceryAppColors.tela
                                                        .withOpacity(0.12),
                                                    blurRadius: 15,
                                                    offset: Offset(0, 5),
                                                  ),
                                                ],
                                              ),
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  // Product Image with Featured Badge
                                                  Expanded(
                                                    flex: 3,
                                                    child: Container(
                                                      decoration: BoxDecoration(
                                                        borderRadius:
                                                            BorderRadius.only(
                                                          topLeft:
                                                              Radius.circular(
                                                                  18),
                                                          topRight:
                                                              Radius.circular(
                                                                  18),
                                                        ),
                                                      ),
                                                      child: Stack(
                                                        children: [
                                                          ClipRRect(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .only(
                                                              topLeft: Radius
                                                                  .circular(18),
                                                              topRight: Radius
                                                                  .circular(18),
                                                            ),
                                                            child:
                                                                CachedNetworkImage(
                                                              width: double
                                                                  .infinity,
                                                              fit: BoxFit.cover,
                                                              imageUrl: GroceryAppConstant
                                                                      .Product_Imageurl +
                                                                  (products1[index]
                                                                          .img ??
                                                                      ""),
                                                              placeholder:
                                                                  (context,
                                                                          url) =>
                                                                      Container(
                                                                decoration:
                                                                    BoxDecoration(
                                                                  gradient:
                                                                      LinearGradient(
                                                                    colors: [
                                                                      GroceryAppColors
                                                                          .tela
                                                                          .withOpacity(
                                                                              0.1),
                                                                      GroceryAppColors
                                                                          .telamoredeep
                                                                          .withOpacity(
                                                                              0.1),
                                                                    ],
                                                                  ),
                                                                ),
                                                                child: Center(
                                                                  child:
                                                                      CircularProgressIndicator(
                                                                    color:
                                                                        GroceryAppColors
                                                                            .tela,
                                                                    strokeWidth:
                                                                        2.0,
                                                                  ),
                                                                ),
                                                              ),
                                                              errorWidget:
                                                                  (context, url,
                                                                          error) =>
                                                                      Container(
                                                                decoration:
                                                                    BoxDecoration(
                                                                  gradient:
                                                                      LinearGradient(
                                                                    colors: [
                                                                      GroceryAppColors
                                                                          .tela
                                                                          .withOpacity(
                                                                              0.1),
                                                                      GroceryAppColors
                                                                          .telamoredeep
                                                                          .withOpacity(
                                                                              0.1),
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
                                                              ),
                                                            ),
                                                          ),
                                                          // Featured Badge
                                                          Positioned(
                                                            top: 8,
                                                            left: 8,
                                                            child: Container(
                                                              padding: EdgeInsets
                                                                  .symmetric(
                                                                      horizontal:
                                                                          6,
                                                                      vertical:
                                                                          3),
                                                              decoration:
                                                                  BoxDecoration(
                                                                gradient:
                                                                    LinearGradient(
                                                                  colors: [
                                                                    GroceryAppColors
                                                                        .tela,
                                                                    GroceryAppColors
                                                                        .telamoredeep,
                                                                  ],
                                                                ),
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            10),
                                                              ),
                                                              child: Row(
                                                                mainAxisSize:
                                                                    MainAxisSize
                                                                        .min,
                                                                children: [
                                                                  Icon(
                                                                    Icons.star,
                                                                    color: Colors
                                                                        .white,
                                                                    size: 12,
                                                                  ),
                                                                  SizedBox(
                                                                      width: 4),
                                                                  Text(
                                                                    'Featured',
                                                                    style:
                                                                        TextStyle(
                                                                      color: Colors
                                                                          .white,
                                                                      fontSize:
                                                                          9,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .bold,
                                                                    ),
                                                                  ),
                                                                ],
                                                              ),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ),

                                                  // Product Details
                                                  Expanded(
                                                    flex: 2,
                                                    child: Padding(
                                                      padding:
                                                          EdgeInsets.all(8),
                                                      child: Column(
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          // Product Name
                                                          Text(
                                                            products1[index]
                                                                    .productName ??
                                                                "",
                                                            maxLines: 2,
                                                            overflow:
                                                                TextOverflow
                                                                    .ellipsis,
                                                            style: TextStyle(
                                                              fontSize: 10,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w600,
                                                              color: Color(
                                                                  0xFF2E2E2E),
                                                              height: 1.3,
                                                              letterSpacing:
                                                                  0.2,
                                                            ),
                                                          ),

                                                          Spacer(),

                                                          // Price & Cart Section
                                                          Row(
                                                            mainAxisAlignment:
                                                                MainAxisAlignment
                                                                    .spaceBetween,
                                                            crossAxisAlignment:
                                                                CrossAxisAlignment
                                                                    .center,
                                                            children: [
                                                              Expanded(
                                                                child: Column(
                                                                  crossAxisAlignment:
                                                                      CrossAxisAlignment
                                                                          .start,
                                                                  mainAxisSize:
                                                                      MainAxisSize
                                                                          .min,
                                                                  children: [
                                                                    Text(
                                                                      '\u{20B9}${products1[index].buyPrice ?? ""}',
                                                                      style:
                                                                          TextStyle(
                                                                        fontSize:
                                                                            9,
                                                                        color: Colors
                                                                            .grey[500],
                                                                        decoration:
                                                                            TextDecoration.lineThrough,
                                                                        decorationColor:
                                                                            Colors.grey[500],
                                                                      ),
                                                                    ),
                                                                    SizedBox(
                                                                        height:
                                                                            2),
                                                                    Text(
                                                                      '\u{20B9}${calDiscount(products1[index].buyPrice ?? "", products1[index].discount ?? "")}',
                                                                      style:
                                                                          TextStyle(
                                                                        fontSize:
                                                                            13,
                                                                        fontWeight:
                                                                            FontWeight.bold,
                                                                        color: GroceryAppColors
                                                                            .telamoredeep,
                                                                        letterSpacing:
                                                                            0.3,
                                                                      ),
                                                                    ),
                                                                  ],
                                                                ),
                                                              ),
                                                              InkWell(
                                                                onTap:
                                                                    () async {
                                                                  if (GroceryAppConstant
                                                                      .isLogin) {
                                                                    SharedPreferences
                                                                        pref =
                                                                        await SharedPreferences
                                                                            .getInstance();

                                                                    String mrp_price = calDiscount(
                                                                        products1[index].buyPrice ??
                                                                            "",
                                                                        products1[index].discount ??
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
                                                                        products1[index].sgst ??
                                                                            "");
                                                                    String gst_cgst = calGst(
                                                                        mrp_price,
                                                                        products1[index].cgst ??
                                                                            "");

                                                                    String adiscount = calDiscount(
                                                                        products1[index].buyPrice ??
                                                                            "",
                                                                        products1[index].msrp !=
                                                                                null
                                                                            ? products1[index].msrp ??
                                                                                ""
                                                                            : "0");

                                                                    admindiscountprice = (double.parse(products1[index].buyPrice ??
                                                                            "") -
                                                                        double.parse(
                                                                            adiscount));

                                                                    String
                                                                        color =
                                                                        "";
                                                                    String
                                                                        size =
                                                                        "";

                                                                    _addToproducts(
                                                                        products1[index].productIs ??
                                                                            "",
                                                                        products1[index].productName ??
                                                                            "",
                                                                        products1[index]
                                                                            .img!,
                                                                        int.parse(
                                                                            mrp_price),
                                                                        int.parse(products1[index].count ??
                                                                            ""),
                                                                        color,
                                                                        size,
                                                                        products1[index].productDescription ??
                                                                            "",
                                                                        gst_sgst,
                                                                        gst_cgst,
                                                                        products1[index].discount ??
                                                                            "",
                                                                        dicountValue
                                                                            .toString(),
                                                                        products1[index].APMC ??
                                                                            "",
                                                                        admindiscountprice
                                                                            .toString(),
                                                                        products1[index].buyPrice ??
                                                                            "",
                                                                        products1[index].shipping ??
                                                                            "",
                                                                        products1[index].quantityInStock ??
                                                                            "");

                                                                    setState(
                                                                        () {
                                                                      GroceryAppConstant
                                                                          .carditemCount++;
                                                                      log(GroceryAppConstant
                                                                          .carditemCount
                                                                          .toString());
                                                                      groceryCartItemCount(
                                                                          GroceryAppConstant
                                                                              .carditemCount);
                                                                      AppConstent
                                                                          .cc++;
                                                                      pref.setInt(
                                                                          "cc",
                                                                          AppConstent
                                                                              .cc);
                                                                    });

                                                                    Navigator
                                                                        .push(
                                                                      context,
                                                                      MaterialPageRoute(
                                                                        builder:
                                                                            (context) =>
                                                                                WishList(),
                                                                      ),
                                                                    );
                                                                  } else {
                                                                    Navigator
                                                                        .push(
                                                                      context,
                                                                      MaterialPageRoute(
                                                                        builder:
                                                                            (context) =>
                                                                                SignInPage(),
                                                                      ),
                                                                    );
                                                                  }
                                                                },
                                                                child:
                                                                    Container(
                                                                  padding:
                                                                      EdgeInsets
                                                                          .all(
                                                                              8),
                                                                  decoration:
                                                                      BoxDecoration(
                                                                    color: Color(
                                                                        0xFFE91E63),
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                            10),
                                                                    boxShadow: [
                                                                      BoxShadow(
                                                                        color: Color(0xFFE91E63)
                                                                            .withOpacity(0.3),
                                                                        blurRadius:
                                                                            6,
                                                                        offset: Offset(
                                                                            0,
                                                                            3),
                                                                      ),
                                                                    ],
                                                                  ),
                                                                  child: Icon(
                                                                    Icons
                                                                        .add_shopping_cart_rounded,
                                                                    color: Colors
                                                                        .white,
                                                                    size: 14,
                                                                  ),
                                                                ),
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
                                          );
                                        },
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            )
                          : Container(),
                      Container(
                        height: 6,
                      ),

                      // getfeatures("yes""0") featured products ends

//                     //  promotional banner starts
//                     imageUrl.isEmpty
//                         ? Container()
//                         : Container(
//                             height: 170,
//                             width: MediaQuery.of(context).size.width,
//                             margin: EdgeInsets.all(8),
//                             padding: EdgeInsets.all(10),
//                             decoration: new BoxDecoration(
// //                              color: AppColors.white,

//                               image: DecorationImage(
//                                 fit: BoxFit.fill,
//                                 image: imageUrl.isEmpty
//                                     ? AssetImage("assets/images/logo.png")
//                                     : NetworkImage(
//                                         "${GroceryAppConstant.mainurl + promotionBanner.path + promotionBanner.images}"),
//                               ),
//                               borderRadius: BorderRadius.circular(6),

//                               color: Colors.white,
//                             ),
//                           ),

                      //  promotional banner starts

                      imageUrl != null
                          ? imageUrl.length > 0
                              ? Container(
                                  height: 180.0,
                                  child: imageUrl != null
                                      ? imageUrl.length > 0
                                          ? PageView.builder(
                                              itemCount: imageUrl.length,
                                              itemBuilder: (ctx, index) {
                                                return Container(
                                                  child: GestureDetector(
                                                    child: Container(
                                                      height: 170,
                                                      width:
                                                          MediaQuery.of(context)
                                                              .size
                                                              .width,
                                                      margin: EdgeInsets.all(8),
                                                      padding:
                                                          EdgeInsets.all(10),
                                                      decoration:
                                                          new BoxDecoration(
//                              color: AppColors.white,

                                                        image: DecorationImage(
                                                          fit: BoxFit.fill,
                                                          image: imageUrl
                                                                  .isEmpty
                                                              ? AssetImage(
                                                                      "assets/images/logo.png")
                                                                  as ImageProvider
                                                              : NetworkImage(
                                                                  "${GroceryAppConstant.mainurl + promotionBanner.path! + promotionBanner.images!}"),
                                                        ),
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(6),

                                                        color: Colors.white,
                                                      ),
                                                    ),
                                                  ),
                                                );
                                              },
                                            )
                                          : Center(
                                              child: CircularProgressIndicator(
                                                backgroundColor:
                                                    GroceryAppColors.tela,
                                              ),
                                            )
                                      : Container())
                              : Container()
                          : Container(),

                      // Modern New Arrival Section
                      dilofdayProducts.length > 0
                          ? Container(
                              margin: EdgeInsets.only(top: 20),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // Modern Section Header (matching other sections style)
                                  Container(
                                    padding: EdgeInsets.symmetric(
                                        horizontal: 20, vertical: 16),
                                    decoration: BoxDecoration(
                                      gradient: LinearGradient(
                                        begin: Alignment.centerLeft,
                                        end: Alignment.centerRight,
                                        colors: [
                                          Colors.white,
                                          GroceryAppColors.tela
                                              .withOpacity(0.05),
                                        ],
                                      ),
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              "New Arrivals",
                                              style: TextStyle(
                                                color: GroceryAppColors
                                                    .telamoredeep,
                                                fontSize: 18,
                                                fontWeight: FontWeight.bold,
                                                letterSpacing: 0.3,
                                              ),
                                            ),
                                            SizedBox(height: 4),
                                            Text(
                                              "Fresh products, just for you",
                                              style: TextStyle(
                                                color: GroceryAppColors.tela,
                                                fontSize: 12,
                                                fontWeight: FontWeight.w500,
                                              ),
                                            ),
                                          ],
                                        ),
                                        Row(
                                          children: [
                                            Container(
                                              padding: EdgeInsets.symmetric(
                                                  horizontal: 12, vertical: 6),
                                              decoration: BoxDecoration(
                                                gradient: LinearGradient(
                                                  colors: [
                                                    const Color.fromARGB(
                                                        255, 214, 20, 81),
                                                    const Color.fromARGB(
                                                        255, 232, 29, 127),
                                                  ],
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(20),
                                              ),
                                              child: GestureDetector(
                                                onTap: () {
                                                  Navigator.push(
                                                    context,
                                                    MaterialPageRoute(
                                                      builder: (context) =>
                                                          ProductList("new",
                                                              "New Arrival"),
                                                    ),
                                                  );
                                                },
                                                child: Text(
                                                  'View All',
                                                  style: TextStyle(
                                                    color: Colors.white,
                                                    fontSize: 12,
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                                ),
                                              ),
                                            ),
                                            SizedBox(width: 8),
                                            Container(
                                              padding: EdgeInsets.all(8),
                                              decoration: BoxDecoration(
                                                gradient: LinearGradient(
                                                  colors: [
                                                    const Color.fromARGB(
                                                        255, 179, 5, 63),
                                                    const Color.fromARGB(
                                                        255, 223, 11, 103),
                                                  ],
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(12),
                                                boxShadow: [
                                                  BoxShadow(
                                                    color: GroceryAppColors.tela
                                                        .withOpacity(0.3),
                                                    blurRadius: 8,
                                                    offset: Offset(0, 4),
                                                  ),
                                                ],
                                              ),
                                              child: Icon(
                                                Icons.new_releases_outlined,
                                                color: Colors.white,
                                                size: 20,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),

                                  // Modern New Arrival Grid with Unique Design
                                  Container(
                                    padding: EdgeInsets.all(8),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.black.withOpacity(0.05),
                                          blurRadius: 10,
                                          offset: Offset(0, 2),
                                        ),
                                      ],
                                    ),
                                    child: GridView.count(
                                      physics: NeverScrollableScrollPhysics(),
                                      shrinkWrap: true,
                                      crossAxisCount: 2,
                                      childAspectRatio: 0.85,
                                      crossAxisSpacing: 12,
                                      mainAxisSpacing: 12,
                                      children: List.generate(
                                        dilofdayProducts.length > 8
                                            ? 8
                                            : dilofdayProducts.length,
                                        (index) {
                                          return GestureDetector(
                                            onTap: () {
                                              Navigator.push(
                                                context,
                                                MaterialPageRoute(
                                                  builder: (context) =>
                                                      ProductDetails(
                                                          dilofdayProducts[
                                                              index]),
                                                ),
                                              );
                                            },
                                            child: Container(
                                              decoration: BoxDecoration(
                                                gradient: LinearGradient(
                                                  begin: Alignment.topLeft,
                                                  end: Alignment.bottomRight,
                                                  colors: [
                                                    Colors.white,
                                                    Color(0xFFF8FFF8),
                                                  ],
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(20),
                                                border: Border.all(
                                                  color: Color(0xFF4CAF50)
                                                      .withOpacity(0.2),
                                                  width: 1.5,
                                                ),
                                                boxShadow: [
                                                  BoxShadow(
                                                    color: Color(0xFF4CAF50)
                                                        .withOpacity(0.1),
                                                    blurRadius: 16,
                                                    offset: Offset(0, 6),
                                                  ),
                                                ],
                                              ),
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  // Product Image with New Badge
                                                  Expanded(
                                                    flex: 3,
                                                    child: Container(
                                                      decoration: BoxDecoration(
                                                        borderRadius:
                                                            BorderRadius.only(
                                                          topLeft:
                                                              Radius.circular(
                                                                  20),
                                                          topRight:
                                                              Radius.circular(
                                                                  20),
                                                        ),
                                                      ),
                                                      child: Stack(
                                                        children: [
                                                          ClipRRect(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .only(
                                                              topLeft: Radius
                                                                  .circular(20),
                                                              topRight: Radius
                                                                  .circular(20),
                                                            ),
                                                            child:
                                                                CachedNetworkImage(
                                                              width: double
                                                                  .infinity,
                                                              fit: BoxFit.cover,
                                                              imageUrl: GroceryAppConstant
                                                                      .Product_Imageurl +
                                                                  (dilofdayProducts[
                                                                              index]
                                                                          .img ??
                                                                      ""),
                                                              placeholder:
                                                                  (context,
                                                                          url) =>
                                                                      Container(
                                                                decoration:
                                                                    BoxDecoration(
                                                                  gradient:
                                                                      LinearGradient(
                                                                    colors: [
                                                                      Color(0xFF4CAF50)
                                                                          .withOpacity(
                                                                              0.1),
                                                                      Color(0xFF2E7D32)
                                                                          .withOpacity(
                                                                              0.2),
                                                                    ],
                                                                  ),
                                                                ),
                                                                child: Center(
                                                                  child:
                                                                      CircularProgressIndicator(
                                                                    color: Color(
                                                                        0xFF4CAF50),
                                                                    strokeWidth:
                                                                        2.0,
                                                                  ),
                                                                ),
                                                              ),
                                                              errorWidget:
                                                                  (context, url,
                                                                          error) =>
                                                                      Container(
                                                                decoration:
                                                                    BoxDecoration(
                                                                  gradient:
                                                                      LinearGradient(
                                                                    colors: [
                                                                      Color(0xFF4CAF50)
                                                                          .withOpacity(
                                                                              0.1),
                                                                      Color(0xFF2E7D32)
                                                                          .withOpacity(
                                                                              0.2),
                                                                    ],
                                                                  ),
                                                                ),
                                                                child: Icon(
                                                                  Icons
                                                                      .image_not_supported_outlined,
                                                                  color: Color(
                                                                      0xFF2E7D32),
                                                                  size: 32,
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                          // New Badge with Modern Design
                                                          Positioned(
                                                            top: 8,
                                                            right: 8,
                                                            child: Container(
                                                              padding: EdgeInsets
                                                                  .symmetric(
                                                                      horizontal:
                                                                          10,
                                                                      vertical:
                                                                          5),
                                                              decoration:
                                                                  BoxDecoration(
                                                                gradient:
                                                                    LinearGradient(
                                                                  colors: [
                                                                    Color
                                                                        .fromARGB(
                                                                            255,
                                                                            237,
                                                                            20,
                                                                            89),
                                                                    Color
                                                                        .fromARGB(
                                                                            255,
                                                                            220,
                                                                            18,
                                                                            85),
                                                                  ],
                                                                ),
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            15),
                                                                boxShadow: [
                                                                  BoxShadow(
                                                                    color: Color(
                                                                            0xFFFF6B35)
                                                                        .withOpacity(
                                                                            0.4),
                                                                    blurRadius:
                                                                        8,
                                                                    offset:
                                                                        Offset(
                                                                            0,
                                                                            3),
                                                                  ),
                                                                ],
                                                              ),
                                                              child: Row(
                                                                mainAxisSize:
                                                                    MainAxisSize
                                                                        .min,
                                                                children: [
                                                                  Icon(
                                                                    Icons
                                                                        .fiber_new,
                                                                    color: Colors
                                                                        .white,
                                                                    size: 14,
                                                                  ),
                                                                  SizedBox(
                                                                      width: 3),
                                                                  Text(
                                                                    'NEW',
                                                                    style:
                                                                        TextStyle(
                                                                      color: Colors
                                                                          .white,
                                                                      fontSize:
                                                                          10,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .bold,
                                                                    ),
                                                                  ),
                                                                ],
                                                              ),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ),

                                                  // Product Details with Modern Layout
                                                  Expanded(
                                                    flex: 2,
                                                    child: Padding(
                                                      padding:
                                                          EdgeInsets.all(8),
                                                      child: Column(
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          // Product Name
                                                          Text(
                                                            dilofdayProducts[
                                                                        index]
                                                                    .productName ??
                                                                "",
                                                            maxLines: 2,
                                                            overflow:
                                                                TextOverflow
                                                                    .ellipsis,
                                                            style: TextStyle(
                                                              fontSize: 10,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w600,
                                                              color: Color(
                                                                  0xFF2E2E2E),
                                                              height: 1.2,
                                                            ),
                                                          ),

                                                          Spacer(),

                                                          // Price Section with Modern Design
                                                          Row(
                                                            mainAxisAlignment:
                                                                MainAxisAlignment
                                                                    .spaceBetween,
                                                            children: [
                                                              Column(
                                                                crossAxisAlignment:
                                                                    CrossAxisAlignment
                                                                        .start,
                                                                children: [
                                                                  Text(
                                                                    '\u{20B9}${dilofdayProducts[index].buyPrice ?? ""}',
                                                                    style:
                                                                        TextStyle(
                                                                      fontSize:
                                                                          13,
                                                                      color: Colors
                                                                              .grey[
                                                                          500],
                                                                      decoration:
                                                                          TextDecoration
                                                                              .lineThrough,
                                                                      decorationColor:
                                                                          Colors
                                                                              .grey[500],
                                                                    ),
                                                                  ),
                                                                  SizedBox(
                                                                      height:
                                                                          1),
                                                                  Text(
                                                                    '\u{20B9}${calDiscount(dilofdayProducts[index].buyPrice ?? "", dilofdayProducts[index].discount ?? "")}',
                                                                    style:
                                                                        TextStyle(
                                                                      fontSize:
                                                                          13,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .bold,
                                                                      color: GroceryAppColors
                                                                          .telamoredeep,
                                                                      letterSpacing:
                                                                          0.3,
                                                                    ),
                                                                  ),
                                                                ],
                                                              ),
                                                              InkWell(
                                                                onTap:
                                                                    () async {
                                                                  if (GroceryAppConstant
                                                                      .isLogin) {
                                                                    SharedPreferences
                                                                        pref =
                                                                        await SharedPreferences
                                                                            .getInstance();

                                                                    String mrp_price = calDiscount(
                                                                        dilofdayProducts[index].buyPrice ??
                                                                            "",
                                                                        dilofdayProducts[index].discount ??
                                                                            "");
                                                                    totalmrp =
                                                                        double.parse(
                                                                            mrp_price);

                                                                    double
                                                                        dicountValue =
                                                                        double.parse(dilofdayProducts[index].buyPrice ??
                                                                                "") -
                                                                            totalmrp!;

                                                                    String gst_sgst = calGst(
                                                                        mrp_price,
                                                                        dilofdayProducts[index].sgst ??
                                                                            "");
                                                                    String gst_cgst = calGst(
                                                                        mrp_price,
                                                                        dilofdayProducts[index].cgst ??
                                                                            "");

                                                                    String adiscount = calDiscount(
                                                                        dilofdayProducts[index].buyPrice ??
                                                                            "",
                                                                        dilofdayProducts[index].msrp !=
                                                                                null
                                                                            ? dilofdayProducts[index].msrp ??
                                                                                ""
                                                                            : "0");

                                                                    admindiscountprice = (double.parse(dilofdayProducts[index].buyPrice ??
                                                                            "") -
                                                                        double.parse(
                                                                            adiscount));

                                                                    String
                                                                        color =
                                                                        "";
                                                                    String
                                                                        size =
                                                                        "";

                                                                    _addToproducts(
                                                                        dilofdayProducts[index].productIs ??
                                                                            "",
                                                                        dilofdayProducts[index].productName ??
                                                                            "",
                                                                        dilofdayProducts[index]
                                                                            .img!,
                                                                        int.parse(
                                                                            mrp_price),
                                                                        int.parse(dilofdayProducts[index].count ??
                                                                            ""),
                                                                        color,
                                                                        size,
                                                                        dilofdayProducts[index].productDescription ??
                                                                            "",
                                                                        gst_sgst,
                                                                        gst_cgst,
                                                                        dilofdayProducts[index].discount ??
                                                                            "",
                                                                        dicountValue
                                                                            .toString(),
                                                                        dilofdayProducts[index].APMC ??
                                                                            "",
                                                                        admindiscountprice
                                                                            .toString(),
                                                                        dilofdayProducts[index].buyPrice ??
                                                                            "",
                                                                        dilofdayProducts[index].shipping ??
                                                                            "",
                                                                        dilofdayProducts[index].quantityInStock ??
                                                                            "");

                                                                    setState(
                                                                        () {
                                                                      GroceryAppConstant
                                                                          .carditemCount++;
                                                                      log(GroceryAppConstant
                                                                          .carditemCount
                                                                          .toString());
                                                                      groceryCartItemCount(
                                                                          GroceryAppConstant
                                                                              .carditemCount);
                                                                      AppConstent
                                                                          .cc++;
                                                                      pref.setInt(
                                                                          "cc",
                                                                          AppConstent
                                                                              .cc);
                                                                    });

                                                                    Navigator
                                                                        .push(
                                                                      context,
                                                                      MaterialPageRoute(
                                                                        builder:
                                                                            (context) =>
                                                                                WishList(),
                                                                      ),
                                                                    );
                                                                  } else {
                                                                    Navigator
                                                                        .push(
                                                                      context,
                                                                      MaterialPageRoute(
                                                                        builder:
                                                                            (context) =>
                                                                                SignInPage(),
                                                                      ),
                                                                    );
                                                                  }
                                                                },
                                                                child:
                                                                    Container(
                                                                  padding:
                                                                      EdgeInsets
                                                                          .all(
                                                                              7),
                                                                  decoration:
                                                                      BoxDecoration(
                                                                    color: Color(
                                                                        0xFFE91E63),
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                            10),
                                                                    boxShadow: [
                                                                      BoxShadow(
                                                                        color: Color(0xFFE91E63)
                                                                            .withOpacity(0.3),
                                                                        blurRadius:
                                                                            6,
                                                                        offset: Offset(
                                                                            0,
                                                                            3),
                                                                      ),
                                                                    ],
                                                                  ),
                                                                  child: Icon(
                                                                    Icons
                                                                        .add_shopping_cart_rounded,
                                                                    color: Colors
                                                                        .white,
                                                                    size: 14,
                                                                  ),
                                                                ),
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
                                          );
                                        },
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            )
                          : Container(),
                      // New Arrival section ends
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /*Showpop(){
    showDialog(
      barrierDismissible: false, // JUST MENTION THIS LINE
      context: context,
      builder: (BuildContext context) {
        // return object of type Dialog
        return WillPopScope(
          onWillPop: () {},
          child: AlertDialog(
              content: Padding(
                padding: const EdgeInsets.all(5.0),
                child:  Container(
                  height: 110.0,
                  width: 320.0,

                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: <Widget>[
                      Padding(
                          padding:  EdgeInsets.all(5.0),
                          child: Text("New Version is avaliable on Playstore",style: TextStyle(fontSize: 18,color: Colors.black),)
                      ),
//          Padding(
//              padding:  EdgeInsets.all(10.0),
//              child: Text('${_updateInfo.availableVersionCode}',style: TextStyle(fontSize: 18,color: Colors.black),)
//          ),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: <Widget>[
                          (_updateInfo.availableVersionCode-valcgeck)<3? FlatButton(
                              onPressed: (){
                                Navigator.of(context).pop();
                              },
                              child: Text('Cancel !', style: TextStyle(color:GroceryAppColors.black, fontSize: 18.0),)):Row(),

                          FlatButton(
                              onPressed: (){
                                Navigator.of(context).pop();
                                // _launchURL();
                              },
                              child: Text('Update ', style: TextStyle(color:GroceryAppColors.green, fontSize: 18.0),)),

                        ],
                      )
                    ],
                  ),
                ),
              )
          ),
        );
      },
    );
  }*/

//  showDilogue(BuildContext context) {
//    Dialog errorDialog = Dialog(
//      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
//      //this right here
//      child: Container(
//        height: 160.0,
//        width: 300.0,
//
//        child: Column(
//          mainAxisAlignment: MainAxisAlignment.center,
//          children: <Widget>[
//            Padding(
//                padding: EdgeInsets.all(10.0),
//                child: Text("New Version is avaliable on Playstore",
//                  style: TextStyle(fontSize: 18, color: Colors.black),)
//            ),
////          Padding(
////              padding:  EdgeInsets.all(10.0),
////              child: Text('${_updateInfo.availableVersionCode}',style: TextStyle(fontSize: 18,color: Colors.black),)
////          ),
//
//            Row(
//              mainAxisAlignment: MainAxisAlignment.spaceBetween,
//              children: <Widget>[
//                FlatButton(
//                    onPressed: () {
//                      Navigator.of(context).pop();
//                    },
//                    child: Text('Cancel !', style: TextStyle(
//                        color:GroceryAppColors.black, fontSize: 18.0),)),
//
//                FlatButton(
//                    onPressed: () {
//                      Navigator.of(context).pop();
//                      _launchURL();
//                    },
//                    child: Text('Update Now ', style: TextStyle(
//                        color:GroceryAppColors.green, fontSize: 18.0),)),
//
//              ],
//            )
//          ],
//        ),
//      ),
//    );
//    showDialog(
//        context: context, builder: (BuildContext context) => errorDialog);
//  }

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
            double unitPrice = double.parse(existingItem.pprice!) / existingItem.pQuantity!;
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

  _launchURL() async {
    const url = 'https://play.google.com/store/apps/details?id=com.gharbazar';
    if (await canLaunch(url)) {
      await launch(url);
    } else {
      throw 'Could not launch $url';
    }
  }

  void showLongToast(String s) {
    Fluttertoast.showToast(
      msg: s,
      toastLength: Toast.LENGTH_LONG,
    );
  }

  Future cartItemcount(int val) async {
    SharedPreferences pref = await SharedPreferences.getInstance();

    pref.setInt("itemCount", val);
    print(val.toString() + "shair....");
  }
}
