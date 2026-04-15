import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';

import 'package:geolocator/geolocator.dart';
import 'package:royalmart/constent/app_constent.dart';
import 'package:royalmart/grocery/BottomNavigation/categories.dart';
import 'package:royalmart/grocery/BottomNavigation/profile.dart';
import 'package:royalmart/grocery/BottomNavigation/grocery_app_home_screen.dart';
import 'package:royalmart/grocery/BottomNavigation/wishlist.dart';
import 'package:royalmart/grocery/BottomNavigation/new_cat.dart';
import 'package:royalmart/grocery/General/AppConstant.dart';
import 'package:royalmart/grocery/dbhelper/database_helper.dart';
import 'package:royalmart/grocery/model/CategaryModal.dart';
import 'package:http/http.dart' as http;
import 'package:royalmart/grocery/screen/SearchScreen.dart';
import 'package:royalmart/grocery/screen/custom_order.dart';
import 'package:royalmart/grocery/screen/newWishlist.dart';
import 'package:royalmart/screen/wallecttransation.dart';

import 'package:shared_preferences/shared_preferences.dart';

import 'drawer.dart';
import 'my_app_bar.dart';

class GroceryApp extends StatefulWidget {
  @override
  GroceryAppState createState() => GroceryAppState();
}

String mId = "";

class GroceryAppState extends State<GroceryApp> {
  static int countval = 0;
  int cc = 0;
  SharedPreferences? pref;

  void getcartCount() async {
    SharedPreferences pref = await SharedPreferences.getInstance();
    int? cCount = pref.getInt("cc");
    setState(() {
      // log("cart get count------------------->>$cCount");
      if (cCount != null) {
        if (cCount == 0 || cCount < 0) {
          cc = 0;
          AppConstent.cc = 0;
          // log(" AppConstent.cc------------------->>${AppConstent.cc}");
        } else {
          setState(() {
            cc = cCount;
            AppConstent.cc = cCount;
          });
        }
      }
      // log("cart count------------------->>$cc");
    });
  }

  // final translator =GoogleTranslator();
  void gatinfoCount() async {
    log("mid home");
    pref = await SharedPreferences.getInstance();
    mId = pref!.getString("mID").toString();
    log("mid home" + pref!.getString("mID").toString());

    int? Count = pref!.getInt("itemCount");
    bool? ligin = pref!.getBool("isLogin");
    String? userid = pref!.getString("user_id");
    String? image = pref!.getString("pp");
    String? lval = pref!.getString("language");
    //  int cCount = pref!.getInt("cc");
    setState(() {
      lngval = lval != null ? lval : "en";
      // GroceryAppConstant.image = image;
      print(image);
      print("Constant.image=image");
      GroceryAppConstant.user_id = userid ?? "";
      setState(() {
        // if (cc == 0 || cc < 0) {
        //   cc = 0;
        // } else {
        //   cc = cCount;
        //   log("cart count------------------->>$cc");
        // }
      });
      if (ligin != null) {
        GroceryAppConstant.isLogin = ligin;
      } else {
        GroceryAppConstant.isLogin = false;
      }
      if (Count == null) {
        GroceryAppConstant.groceryAppCartItemCount = 0;
      } else {
        GroceryAppConstant.groceryAppCartItemCount = Count;
        countval = Count;
      }
//      print(Constant.carditemCount.toString()+"itemCount");
    });
  }

  Position? position;
  getAddress(double lat, double long) async {
    var addresses = await placemarkFromCoordinates(lat, long);

    var first = addresses.first;
    setState(() {
      // valArea=first.subLocality+ " "+first.subAdminArea.toString()+" "+first.featureName.toString()+" "+first.thoroughfare.toString()+""+first.postalCode.toString();
      var address = first.subLocality.toString() +
          " " +
          first.subLocality.toString() +
          " " +
          first.thoroughfare.toString() +
          " ";

      print('Rahul ${address}');
      pref!.setString("lat", lat.toString());
      pref!.setString("lat", lat.toString());
      pref!.setString("add", address.toString().replaceAll("null", ""));
    });
  }

  void _getCurrentLocation() async {
    await Geolocator.requestPermission();
    Position res = await Geolocator.getCurrentPosition();
    if (mounted) {
      setState(() {
        position = res;
        GroceryAppConstant.latitude = position!.latitude;
        GroceryAppConstant.longitude = position!.longitude;
        print(
            ' lat ${GroceryAppConstant.latitude},${GroceryAppConstant.longitude}');
        getAddress(GroceryAppConstant.latitude, GroceryAppConstant.longitude);
      });
    }
  }

  int count = 0;
  @override
  void initState() {
    // mId = pref.getString("mID");
    log(mId.toString());
    getcartCount();
    _getCurrentLocation();
    super.initState();
    gatinfoCount();
  }

  String? lngval;
  final GlobalKey<ScaffoldState> _scaffoldKey = new GlobalKey<ScaffoldState>();

  final GroceryAppHomeScreen _screen = GroceryAppHomeScreen();
  final Cgategorywise _categories = Cgategorywise("0");
  final WalltReport _WalltReport = WalltReport(
    ShowAppBar: false,
  );
  final WishList _cartitem = WishList();
  final ProfileView _profilePage = ProfileView();

  final CustomOrder _customOrder = CustomOrder();
  int _current = 0;
  int _selectedIndex = 0;
  Widget _showPage = new GroceryAppHomeScreen();
  List<Widget> screems = [
    GroceryAppHomeScreen(),
    Cgategorywise("0"),
    WalltReport(
      ShowAppBar: false,
    ),
    WishList(),
    ProfileView(),
  ];

  Widget _PageChooser(int page) {
    switch (page) {
      case 0:
        _onItemTapped(0);
        return _screen;
        break;
      case 1:
        _onItemTapped(1);
        return _categories;
        break;
      case 2:
        _onItemTapped(2);
        return _WalltReport;
        break;
      case 3:
        _onItemTapped(3);
        return _cartitem;
        break;
      case 4:
        _onItemTapped(4);
        return _profilePage;
        break;
      default:
        return Container(
          child: Center(
            child: Text('No Page is found'),
          ),
        );
    }
  }

  String? appname;
  String? hm, cat, cart, hlp;
  static String? cathome;
  bool check = false;
  _displayDialog(BuildContext context) async {
    return showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) {
          return AlertDialog(
            scrollable: true,
            title: Text('Select City'),
            content: Container(
              width: double.maxFinite,
              height: 400,
              child: FutureBuilder(
                  future: getPcity(),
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
//                                margin: EdgeInsets.only(right: 10),

                              child: InkWell(
                                onTap: () {
                                  setState(() {
                                    check = true;
                                    pref!.setString('city',
                                        snapshot.data![index].places ?? "");
                                    pref!.setString('cityid',
                                        snapshot.data![index].loc_id ?? "");
                                    GroceryAppConstant.cityid =
                                        snapshot.data![index].loc_id ?? "";
                                    GroceryAppConstant.citname =
                                        snapshot.data![index].places ?? "";
                                    Navigator.pop(context);

                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) => GroceryApp()),
                                    );
                                  });
                                },
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: <Widget>[
                                    Card(
                                      child: Container(
                                        width:
                                            MediaQuery.of(context).size.width,
                                        padding: EdgeInsets.all(10),
                                        child: Padding(
                                          padding: EdgeInsets.only(
                                              left: 0, right: 0),
                                          child: Text(
                                            snapshot.data![index].places ?? "",
                                            overflow: TextOverflow.ellipsis,
                                            maxLines: 2,
                                            style: TextStyle(
                                              fontSize: 15,
                                              color: GroceryAppColors.black,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    // Divider(
                                    //
                                    //   color: AppColors.black,
                                    // ),
                                  ],
                                ),
                              ),
                            );
                          });
                    }
                    return Center(child: CircularProgressIndicator());
                  }),
            ),
            actions: <Widget>[
              new TextButton(
                child: Text(
                  'CANCEL',
                  style: TextStyle(color: check ? Colors.green : Colors.grey),
                ),
                onPressed: () {
                  check
                      ? Navigator.of(context).pop()
                      : showLongToast("Please Select city");
                },
              )
            ],
          );
        });
  }

  void _onItemTapped(int index) async {
    setState(() {
      _selectedIndex = index;
    });

    log("mid home");
    pref = await SharedPreferences.getInstance();
    mId = pref!.getString("mID") ?? "";
    log("mid home const" + GroceryAppConstant.mid);
  }

  exitApp() async {
    await showDialog<bool>(
        context: context,
        builder: (c) => AlertDialog(
              title: Text('Warning'),
              content: Text('Do you really want to exit'),
              actions: [
                TextButton(
                  child: Text('Yes'),
                  onPressed: () => {
                    exit(0),
                  },
                ),
                TextButton(
                  child: Text('No'),
                  onPressed: () => Navigator.pop(c, false),
                ),
              ],
            ));
  }

  @override
  Widget build(BuildContext context) {
    getcartCount();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      //getcartCount();
    });
    return WillPopScope(
      onWillPop: () async {
        return exitApp();
        //}
        // we can now close the app.
        //return true;
      },
      child: Scaffold(
        key: _scaffoldKey,
        backgroundColor: Colors.white,

        drawer: Drawer(
          child: AppDrawer(),
        ),
        appBar: AppBar(
          elevation: 0,
          flexibleSpace: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
                colors: [
                  Colors.white,
                  const Color.fromARGB(255, 210, 18, 91).withOpacity(0.08),
                ],
              ),
            ),
          ),
          backgroundColor: Colors.transparent,
          centerTitle: true,
          title: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: EdgeInsets.all(8),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      const Color.fromARGB(255, 236, 16, 104),
                      const Color.fromARGB(255, 224, 12, 108),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: GroceryAppColors.tela.withOpacity(0.3),
                      blurRadius: 8,
                      offset: Offset(0, 3),
                    ),
                  ],
                ),
              ),
              SizedBox(width: 10),
              Text(
                'BEAUTY HAVEN',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: GroceryAppColors.telamoredeep,
                  letterSpacing: 2.0,
                ),
              ),
            ],
          ),
          leading: IconButton(
            onPressed: () {
              _scaffoldKey.currentState!.openDrawer();
            },
            icon: Container(
              padding: EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 227, 28, 84).withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                Icons.menu_rounded,
                color: const Color.fromARGB(255, 219, 24, 99),
                size: 20,
              ),
            ),
          ),
          actions: <Widget>[
            InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const NewWishList()),
                );
              },
              child: Container(
                margin: EdgeInsets.only(right: 10),
                child: Stack(
                  children: <Widget>[
                    Padding(
                      padding: EdgeInsets.only(right: 8),
                      child: Container(
                        padding: EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [
                              const Color.fromARGB(255, 227, 18, 109)
                                  .withOpacity(0.15),
                              const Color.fromARGB(255, 219, 29, 92)
                                  .withOpacity(0.15),
                            ],
                          ),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: GroceryAppColors.tela.withOpacity(0.2),
                            width: 1,
                          ),
                        ),
                        child: Icon(
                          Icons.shopping_cart_rounded,
                          color: GroceryAppColors.tela,
                          size: 20,
                        ),
                      ),
                    ),
                    // Cart Badge with Pink Theme
                    if (cc > 0)
                      Positioned(
                        right: 0,
                        top: -7,
                        child: Container(
                          padding: EdgeInsets.all(5),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                Color(0xFFE91E63),
                                Color(0xFFC2185B),
                              ],
                            ),
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: [
                              BoxShadow(
                                color: Color(0xFFE91E63).withOpacity(0.5),
                                blurRadius: 8,
                                offset: Offset(0, 2),
                              ),
                            ],
                          ),
                          constraints: BoxConstraints(
                            minWidth: 20,
                            minHeight: 20,
                          ),
                          child: Text(
                            '$cc',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 11,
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
          ],
        ),
//              MyAppBar(
//                scaffoldKey: _scaffoldKey,
//              ),
        bottomNavigationBar: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Colors.white,
                GroceryAppColors.tela.withOpacity(0.03),
              ],
            ),
            boxShadow: [
              BoxShadow(
                color: GroceryAppColors.tela.withOpacity(0.1),
                spreadRadius: 1,
                blurRadius: 20,
                offset: Offset(0, -5),
              ),
            ],
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(25),
              topRight: Radius.circular(25),
            ),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(25),
              topRight: Radius.circular(25),
            ),
            child: BottomNavigationBar(
              items: [
                BottomNavigationBarItem(
                  icon: Container(
                    padding: EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      gradient: _selectedIndex == 0
                          ? LinearGradient(
                              colors: [
                                Color(0xFFE91E63).withOpacity(0.2),
                                Color(0xFF9C27B0).withOpacity(0.2),
                              ],
                            )
                          : null,
                      borderRadius: BorderRadius.circular(15),
                      border: _selectedIndex == 0
                          ? Border.all(
                              color: Color(0xFFE91E63).withOpacity(0.3),
                              width: 1.5,
                            )
                          : null,
                    ),
                    child: Icon(
                      _selectedIndex == 0
                          ? Icons.home_rounded
                          : Icons.home_outlined,
                      color: _selectedIndex == 0
                          ? Color(0xFFE91E63)
                          : Colors.grey[600],
                      size: 26,
                    ),
                  ),
                  label: 'Home',
                ),
                BottomNavigationBarItem(
                  icon: Container(
                    padding: EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      gradient: _selectedIndex == 1
                          ? LinearGradient(
                              colors: [
                                Color(0xFFFF9800).withOpacity(0.2),
                                Color(0xFFE65100).withOpacity(0.2),
                              ],
                            )
                          : null,
                      borderRadius: BorderRadius.circular(15),
                      border: _selectedIndex == 1
                          ? Border.all(
                              color: Color(0xFFFF9800).withOpacity(0.3),
                              width: 1.5,
                            )
                          : null,
                    ),
                    child: Icon(
                      _selectedIndex == 1
                          ? Icons.category_rounded
                          : Icons.category_outlined,
                      color: _selectedIndex == 1
                          ? Color(0xFFFF9800)
                          : Colors.grey[600],
                      size: 26,
                    ),
                  ),
                  label: 'Category',
                ),
                BottomNavigationBarItem(
                  icon: Container(
                    padding: EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      gradient: _selectedIndex == 2
                          ? LinearGradient(
                              colors: [
                                GroceryAppColors.tela.withOpacity(0.2),
                                GroceryAppColors.telamoredeep.withOpacity(0.2),
                              ],
                            )
                          : null,
                      borderRadius: BorderRadius.circular(15),
                      border: _selectedIndex == 2
                          ? Border.all(
                              color: GroceryAppColors.tela.withOpacity(0.3),
                              width: 1.5,
                            )
                          : null,
                    ),
                    child: Icon(
                      _selectedIndex == 2
                          ? Icons.account_balance_wallet_rounded
                          : Icons.account_balance_wallet_outlined,
                      color: _selectedIndex == 2
                          ? GroceryAppColors.tela
                          : Colors.grey[600],
                      size: 26,
                    ),
                  ),
                  label: 'Wallet',
                ),
                BottomNavigationBarItem(
                  icon: Container(
                    padding: EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      gradient: _selectedIndex == 3
                          ? LinearGradient(
                              colors: [
                                Color(0xFF4CAF50).withOpacity(0.2),
                                Color(0xFF2E7D32).withOpacity(0.2),
                              ],
                            )
                          : null,
                      borderRadius: BorderRadius.circular(15),
                      border: _selectedIndex == 3
                          ? Border.all(
                              color: Color(0xFF4CAF50).withOpacity(0.3),
                              width: 1.5,
                            )
                          : null,
                    ),
                    child: Icon(
                      _selectedIndex == 3
                          ? Icons.shopping_cart_rounded
                          : Icons.shopping_cart_outlined,
                      color: _selectedIndex == 3
                          ? Color(0xFF4CAF50)
                          : Colors.grey[600],
                      size: 26,
                    ),
                  ),
                  label: 'Cart',
                ),
                BottomNavigationBarItem(
                  icon: Container(
                    padding: EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      gradient: _selectedIndex == 4
                          ? LinearGradient(
                              colors: [
                                Color(0xFF9C27B0).withOpacity(0.2),
                                Color(0xFF6A1B9A).withOpacity(0.2),
                              ],
                            )
                          : null,
                      borderRadius: BorderRadius.circular(15),
                      border: _selectedIndex == 4
                          ? Border.all(
                              color: Color(0xFF9C27B0).withOpacity(0.3),
                              width: 1.5,
                            )
                          : null,
                    ),
                    child: Icon(
                      _selectedIndex == 4
                          ? Icons.person_rounded
                          : Icons.person_outline,
                      color: _selectedIndex == 4
                          ? Color(0xFF9C27B0)
                          : Colors.grey[600],
                      size: 26,
                    ),
                  ),
                  label: 'Profile',
                ),
              ],
              currentIndex: _selectedIndex,
              selectedItemColor: Color(0xFFE91E63),
              unselectedItemColor: Colors.grey[600],
              backgroundColor: Colors.transparent,
              type: BottomNavigationBarType.fixed,
              elevation: 0,
              selectedLabelStyle: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 12,
                letterSpacing: 0.3,
              ),
              unselectedLabelStyle: TextStyle(
                fontWeight: FontWeight.w500,
                fontSize: 11,
              ),
              onTap: (int index) {
                setState(() {
                  _selectedIndex = index;
                });
              },
            ),
          ),
        ),
        body: screems[_selectedIndex],

//         body: Container(
//             color: GroceryAppColors.tela,
// //    margin: EdgeInsets.symmetric(vertical: 0.0, horizontal: 10),
//             child: _showPage),
      ),
    );
  }
}
