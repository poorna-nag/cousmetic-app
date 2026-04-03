import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
// import 'package:launch_review/launch_review.dart';  // Temporarily disabled - package discontinued
import 'package:royalmart/BottomNavigation/categories.dart';
import 'package:royalmart/BottomNavigation/profile.dart';
import 'package:royalmart/BottomNavigation/food_app_home_screen.dart';
import 'package:royalmart/BottomNavigation/wishlist.dart';
import 'package:royalmart/General/AppConstant.dart';
import 'package:royalmart/Utils.dart';
import 'package:royalmart/dbhelper/database_helper.dart';
import 'package:royalmart/screen/CustomeOrder.dart';
import 'package:royalmart/screen/SearchScreen.dart';
import 'package:royalmart/screen/feedback.dart';
import 'package:royalmart/utils/dimensions.dart';
import 'package:royalmart/widgets/bottom_nav_item.dart';
import 'package:royalmart/widgets/cart_widget.dart';
import 'package:share_plus/share_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'drawer.dart';
import 'my_app_bar.dart';

class MyApp1 extends StatefulWidget {
  @override
  MyApp1State createState() => MyApp1State();
}

class MyApp1State extends State<MyApp1> {
  static int? countval = 0;
  SharedPreferences? pref;

  void gatinfoCount() async {
    pref = await SharedPreferences.getInstance();
    double latitud = double.parse(
        pref!.getString("lat") != null ? pref!.getString("lat") ?? "" : "00");
    double longitud = double.parse(
        pref!.getString("lng") != null ? pref!.getString("lng") ?? "" : "00");
    int? Count = pref!.getInt("itemCount");
    bool? ligin = pref!.getBool("isLogin");
    String? userid = pref!.getString("user_id");
    String? image = pref!.getString("pp");
    setState(() {
      FoodAppConstant.latitude = latitud;
      FoodAppConstant.longitude = longitud;

      FoodAppConstant.image = image!;
      FoodAppConstant.user_id = userid!;
      if (ligin != null) {
        FoodAppConstant.isLogin = ligin;
      } else {
        FoodAppConstant.isLogin = false;
      }
      if (Count == null) {
        FoodAppConstant.foodAppCartItemCount = 0;
      } else {
        FoodAppConstant.foodAppCartItemCount = Count;
        countval = Count;
      }
//      print(Constant.carditemCount.toString()+"itemCount");
    });
  }

  int count = 0;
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
  void initState() {
//    getData();
    // TODO: implement initState
    super.initState();
    gatinfoCount();
  }

  final GlobalKey<ScaffoldState> _scaffoldKey = new GlobalKey<ScaffoldState>();

  final FoodAppHomeScreen? _screen = FoodAppHomeScreen();
  final Cgategorywise? _categories = Cgategorywise();

//  final Categories _categories = Categories();
  final WishList _cartitem = WishList();
  final ProfileView _profilePage = ProfileView();
  final FeedBack _feedback = FeedBack();

  int _current = 0;
  int _selectedIndex = 0;
  Widget _showPage = new FoodAppHomeScreen();

  Widget _PageChooser(int page) {
    switch (page) {
      case 0:
        _onItemTapped(0);
        return _screen!;
        break;
      case 1:
        _onItemTapped(1);
        return _categories!;
        break;
      case 2:
        _onItemTapped(2);
        return _cartitem;
        break;
      case 3:
        _onItemTapped(3);
        return _feedback; // This will be wallet functionality
        break;
      case 4:
        _onItemTapped(4);
        return _profilePage;
        break;

      default:
        return Container(
          child: Center(
            child: Text(
              'Page does not exist!',
              style: TextStyle(
                fontSize: 16,
                color: FoodAppColors.tela,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        );
    }
  }

  bool check = false;
  _shairApp() {
    // LaunchReview.launch(  // Temporarily disabled - package discontinued
    //   androidAppId: FoodAppConstant.packageName,
    //   iOSAppId: "585027354",
    // );
  }

  _displayDialog(BuildContext context) async {
    return showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) {
          return WillPopScope(
            onWillPop: () async {
              return exitApp();
              //}
              // we can now close the app.
              //return true;
            },
            //}
            // we can now close the app.

            child: AlertDialog(
              scrollable: true,
              title: Text('Please Select City'),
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
                                width:
                                    snapshot.data![index] != 0 ? 130.0 : 230.0,
                                color: Colors.white,
//                                margin: EdgeInsets.only(right: 10),

                                child: InkWell(
                                  onTap: () {
                                    Utils.firstTimeOpen = false;
                                    print("Clickkk-->   ");
                                    print(
                                        "Clickkk-->2  ${snapshot.data![index].places} ");
                                    setState(() {
                                      check = true;
                                      pref!.setString('city',
                                          snapshot.data![index].places ?? "");
                                      pref!.setString('cityid',
                                          snapshot.data![index].loc_id ?? "");
                                      FoodAppConstant.cityid =
                                          snapshot.data![index].loc_id ?? "";
                                      FoodAppConstant.citname =
                                          snapshot.data![index].places ?? "";
                                      Navigator.pop(context);

                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                            builder: (context) => MyApp1()),
                                      );
                                    });
                                  },
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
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
                                              snapshot.data![index].places ??
                                                  "",
                                              overflow: TextOverflow.ellipsis,
                                              maxLines: 2,
                                              style: TextStyle(
                                                fontSize: 15,
                                                color: FoodAppColors.black,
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
                new ElevatedButton(
                  child: Text(
                    'CANCEL',
                    style: TextStyle(
                        color: check ? FoodAppColors.tela : Colors.grey),
                  ),
                  onPressed: () {
                    check
                        ? Navigator.of(context).pop()
                        : showLongToast(" Select city");
                  },
                )
              ],
            ),
          );
        });
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    gatinfoCount();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (Utils.firstTimeOpen == true) {
        //_displayDialog(context);
        Utils.firstTimeOpen = false;
      }
    });

    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: Color(0xFFF8F9FA),

      // Modern Pink AppBar
      appBar: AppBar(
        elevation: 0,
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                FoodAppColors.tela,
                FoodAppColors.telamoredeep,
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        title: ShaderMask(
          shaderCallback: (bounds) => LinearGradient(
            colors: [Colors.white, Colors.white.withOpacity(0.9)],
          ).createShader(bounds),
          child: Text(
            'BEAUTY HAVEN',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              letterSpacing: 2.0,
            ),
          ),
        ),
        centerTitle: true,
        leading: Builder(
          builder: (context) => Container(
            margin: EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: IconButton(
              icon: Icon(
                Icons.menu,
                color: Colors.white,
                size: 22,
              ),
              onPressed: () => Scaffold.of(context).openDrawer(),
            ),
          ),
        ),
        actions: [
          Container(
            margin: EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Stack(
              children: [
                IconButton(
                  icon: Icon(
                    Icons.shopping_bag_outlined,
                    color: Colors.white,
                    size: 22,
                  ),
                  onPressed: () {
                    setState(() {
                      _selectedIndex = 2;
                      _showPage = _PageChooser(2);
                    });
                  },
                ),
                if (FoodAppConstant.foodAppCartItemCount > 0)
                  Positioned(
                    right: 6,
                    top: 6,
                    child: Container(
                      padding: EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                        boxShadow: [
                          BoxShadow(
                            color: FoodAppColors.tela.withOpacity(0.3),
                            blurRadius: 4,
                            offset: Offset(0, 2),
                          ),
                        ],
                      ),
                      constraints: BoxConstraints(
                        minWidth: 18,
                        minHeight: 18,
                      ),
                      child: Text(
                        '${FoodAppConstant.foodAppCartItemCount}',
                        style: TextStyle(
                          color: FoodAppColors.tela,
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
        ],
      ),

      drawer: Drawer(
        child: AppDrawer(),
      ),

      // Modern Pink Bottom Navigation
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: FoodAppColors.tela.withOpacity(0.08),
              blurRadius: 20,
              offset: Offset(0, -4),
            ),
          ],
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(25),
            topRight: Radius.circular(25),
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildNavItem(
                  icon: Icons.home_outlined,
                  activeIcon: Icons.home,
                  label: 'Home',
                  index: 0,
                ),
                _buildNavItem(
                  icon: Icons.apps_outlined,
                  activeIcon: Icons.apps,
                  label: 'Categories',
                  index: 1,
                ),
                _buildNavItem(
                  icon: Icons.shopping_bag_outlined,
                  activeIcon: Icons.shopping_bag,
                  label: 'Cart',
                  index: 2,
                  showBadge: true,
                ),
                _buildNavItem(
                  icon: Icons.favorite_outline,
                  activeIcon: Icons.favorite,
                  label: 'Wishlist',
                  index: 3,
                ),
                _buildNavItem(
                  icon: Icons.person_outline,
                  activeIcon: Icons.person,
                  label: 'Profile',
                  index: 4,
                ),
              ],
            ),
          ),
        ),
      ),

      body: Container(child: _showPage),
    );
  }

  Widget _buildNavItem({
    required IconData icon,
    required IconData activeIcon,
    required String label,
    required int index,
    bool showBadge = false,
  }) {
    bool isSelected = _selectedIndex == index;

    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedIndex = index;
          _showPage = _PageChooser(index);
        });
      },
      child: AnimatedContainer(
        duration: Duration(milliseconds: 300),
        padding: EdgeInsets.symmetric(
          horizontal: isSelected ? 16 : 12,
          vertical: 8,
        ),
        decoration: BoxDecoration(
          gradient: isSelected
              ? LinearGradient(
                  colors: [
                    FoodAppColors.tela.withOpacity(0.15),
                    FoodAppColors.telamoredeep.withOpacity(0.1),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                )
              : null,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Stack(
              children: [
                ShaderMask(
                  shaderCallback: (bounds) => isSelected
                      ? LinearGradient(
                          colors: [
                            FoodAppColors.tela,
                            FoodAppColors.telamoredeep,
                          ],
                        ).createShader(bounds)
                      : LinearGradient(
                          colors: [Colors.grey[600]!, Colors.grey[600]!],
                        ).createShader(bounds),
                  child: Icon(
                    isSelected ? activeIcon : icon,
                    color: Colors.white,
                    size: 24,
                  ),
                ),
                if (showBadge && FoodAppConstant.foodAppCartItemCount > 0)
                  Positioned(
                    right: -2,
                    top: -2,
                    child: Container(
                      padding: EdgeInsets.all(3),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            FoodAppColors.tela,
                            FoodAppColors.telamoredeep,
                          ],
                        ),
                        borderRadius: BorderRadius.circular(10),
                        boxShadow: [
                          BoxShadow(
                            color: FoodAppColors.tela.withOpacity(0.4),
                            blurRadius: 4,
                            offset: Offset(0, 2),
                          ),
                        ],
                      ),
                      constraints: BoxConstraints(
                        minWidth: 16,
                        minHeight: 16,
                      ),
                      child: Text(
                        '${FoodAppConstant.foodAppCartItemCount}',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 9,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
              ],
            ),
            SizedBox(height: 4),
            ShaderMask(
              shaderCallback: (bounds) => isSelected
                  ? LinearGradient(
                      colors: [
                        FoodAppColors.tela,
                        FoodAppColors.telamoredeep,
                      ],
                    ).createShader(bounds)
                  : LinearGradient(
                      colors: [Colors.grey[600]!, Colors.grey[600]!],
                    ).createShader(bounds),
              child: Text(
                label,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 11,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
