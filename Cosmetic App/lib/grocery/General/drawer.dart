import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
// import 'package:launch_review/launch_review.dart';  // Temporarily disabled - package discontinued
import 'package:royalmart/Auth/signin.dart';
import 'package:royalmart/grocery/BottomNavigation/profile.dart';
import 'package:royalmart/grocery/General/AppConstant.dart';
import 'package:royalmart/grocery/General/Home.dart';
import 'package:royalmart/webview/webview.dart';

import 'package:royalmart/grocery/dbhelper/database_helper.dart';

import 'package:royalmart/grocery/screen/ShowAddress.dart';
import 'package:royalmart/grocery/screen/myorder.dart';
import 'package:royalmart/grocery/screen/newWishlist.dart';

import 'package:royalmart/grocery/screen/transaction_pin.dart';
import 'package:royalmart/screen/wallecttransation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:share_plus/share_plus.dart';

class AppDrawer extends StatefulWidget {
  @override
  _AppDrawerState createState() => _AppDrawerState();
}

class _AppDrawerState extends State<AppDrawer> {
  bool? islogin = false;
  String? name, email, image, cityname, mobile;
  int? wcount;
  SharedPreferences? pref;
  void gatinfo() async {
    pref = await SharedPreferences.getInstance();
    islogin = pref!.get("isLogin") as bool?;
    Object? wcount1 = pref!.get("wcount");
    name = pref!.get("name") as String?;
    email = pref!.get("email") as String?;
    image = pref!.get("pp") as String?;
    cityname = pref!.get("city") as String?;
    mobile = pref!.get("mobile") as String?;
    if (islogin == null) {
      islogin = false;
    }

    // print(islogin);
    setState(() {
      GroceryAppConstant.name = name ?? "";
      GroceryAppConstant.email = email ?? "";
      islogin == null
          ? GroceryAppConstant.isLogin = false
          : GroceryAppConstant.isLogin = islogin!;
      GroceryAppConstant.image = image!;
      print(GroceryAppConstant.image);
      GroceryAppConstant.citname = cityname ?? "";

      // print( Constant.image.length);
      wcount = wcount1 as int?;
    });
  }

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
                              margin: EdgeInsets.only(right: 10),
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
                                              left: 10, right: 10),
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

  @override
  void initState() {
    gatinfo();

    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Container(
        color: Color(0xFFFAFAFA),
        child: SafeArea(
          child: Column(
            children: <Widget>[
              // Elegant Header with Profile
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      const Color.fromARGB(255, 243, 108, 135),
                      const Color.fromARGB(255, 235, 95, 160),
                    ],
                  ),
                ),
                child: Column(
                  children: [
                    // Close Button Row
                    Padding(
                      padding:
                          EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "MENU",
                                style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.white,
                                  letterSpacing: 1.5,
                                ),
                              ),
                              Text(
                                "BEAUTY HAVEN",
                                style: TextStyle(
                                  fontSize: 8,
                                  fontWeight: FontWeight.w900,
                                  color: Colors.white.withOpacity(0.8),
                                  letterSpacing: 1.0,
                                ),
                              ),
                            ],
                          ),
                          InkWell(
                            onTap: () => Navigator.pop(context),
                            child: Container(
                              padding: EdgeInsets.all(6),
                              child: Icon(
                                Icons.close_rounded,
                                color: Colors.white,
                                size: 22,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Profile Section
                    if (islogin == true) ...[
                      Padding(
                        padding: EdgeInsets.fromLTRB(24, 8, 24, 28),
                        child: Column(
                          children: [
                            // Profile Picture
                            Container(
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.2),
                                    blurRadius: 16,
                                    offset: Offset(0, 4),
                                  ),
                                ],
                              ),
                              child: CircleAvatar(
                                radius: 38,
                                backgroundColor: Colors.white,
                                child: CircleAvatar(
                                  radius: 36,
                                  backgroundColor: Colors.grey[100],
                                  backgroundImage: image == null ||
                                          image!.isEmpty ||
                                          image ==
                                              "https://www.bigwelt.com/manage/uploads/customers/nopp.png"
                                      ? AssetImage('assets/images/logo.png')
                                          as ImageProvider
                                      : NetworkImage(image!),
                                ),
                              ),
                            ),
                            SizedBox(height: 14),
                            // User Name
                            Text(
                              name ?? "Guest User",
                              style: TextStyle(
                                fontSize: 19,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                                letterSpacing: 0.3,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            SizedBox(height: 4),
                            // Email
                            Text(
                              email ?? "",
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.white.withOpacity(0.9),
                                letterSpacing: 0.3,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                    ] else ...[
                      Padding(
                        padding: EdgeInsets.fromLTRB(24, 8, 24, 28),
                        child: Column(
                          children: [
                            // Guest Icon
                            Container(
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.white.withOpacity(0.2),
                              ),
                              padding: EdgeInsets.all(16),
                              child: Icon(
                                Icons.person_outline_rounded,
                                size: 42,
                                color: Colors.white,
                              ),
                            ),
                            SizedBox(height: 14),
                            Text(
                              "Guest User",
                              style: TextStyle(
                                fontSize: 19,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                                letterSpacing: 0.3,
                              ),
                            ),
                            SizedBox(height: 16),
                            // Sign In Button
                            InkWell(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) => SignInPage()),
                                );
                              },
                              borderRadius: BorderRadius.circular(12),
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                    horizontal: 28, vertical: 10),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(12),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.15),
                                      blurRadius: 8,
                                      offset: Offset(0, 4),
                                    ),
                                  ],
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      Icons.login_rounded,
                                      size: 18,
                                      color: GroceryAppColors.tela,
                                    ),
                                    SizedBox(width: 8),
                                    Text(
                                      "Sign In",
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.bold,
                                        color: GroceryAppColors.tela,
                                        letterSpacing: 0.5,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ],
                ),
              ),

              // Menu Items - Scrollable
              Expanded(
                child: SingleChildScrollView(
                  padding: EdgeInsets.symmetric(vertical: 8),
                  child: Column(
                    children: [
                      _buildCleanMenuItem(
                        icon: Icons.home_rounded,
                        title: 'Home',
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => GroceryApp()),
                          );
                        },
                      ),
                      _buildCleanMenuItem(
                        icon: Icons.person_rounded,
                        title: 'My Profile',
                        onTap: () {
                          if (GroceryAppConstant.isLogin) {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => ProfileView(
                                        changeView: null,
                                      )),
                            );
                          } else {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => SignInPage()),
                            );
                          }
                        },
                      ),
                      _buildCleanMenuItem(
                        icon: Icons.shopping_bag_outlined,
                        title: 'My Orders',
                        onTap: () {
                          if (GroceryAppConstant.isLogin) {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => TrackOrder()),
                            );
                          } else {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => SignInPage()),
                            );
                          }
                        },
                      ),
                      _buildCleanMenuItem(
                        icon: Icons.location_on_outlined,
                        title: 'My Addresses',
                        onTap: () {
                          if (GroceryAppConstant.isLogin) {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => ShowAddress("1")),
                            );
                          } else {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => SignInPage()),
                            );
                          }
                        },
                      ),
                      _buildCleanMenuItem(
                        icon: Icons.favorite_rounded,
                        title: 'Wishlist',
                        onTap: () {
                          if (GroceryAppConstant.isLogin) {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => const NewWishList()),
                            );
                          } else {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => SignInPage()),
                            );
                          }
                        },
                      ),
                      _buildCleanMenuItem(
                        icon: Icons.account_balance_wallet_rounded,
                        title: 'My Wallet',
                        onTap: () {
                          if (GroceryAppConstant.isLogin) {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => WalltReport(
                                        ShowAppBar: true,
                                      )),
                            );
                          } else {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => SignInPage()),
                            );
                          }
                        },
                      ),

                      // Divider Section
                      Container(
                        margin:
                            EdgeInsets.symmetric(vertical: 12, horizontal: 24),
                        height: 1,
                        color: Colors.grey[300],
                      ),

                      _buildCleanMenuItem(
                        icon: Icons.share_rounded,
                        title: 'Share App',
                        onTap: () {
                          Share.share(
                              "Hello! I'm using ${GroceryAppConstant.appname} app to buy groceries online. It's amazing and you should try it too. https://play.google.com/store/apps/details?id=${GroceryAppConstant.packageName}");
                        },
                      ),
                      _buildCleanMenuItem(
                        icon: Icons.info_outline_rounded,
                        title: 'About Us',
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => WebViewClass("About Us",
                                    "${GroceryAppConstant.base_url}about")),
                          );
                        },
                      ),
                      _buildCleanMenuItem(
                        icon: Icons.description_outlined,
                        title: 'Terms & Conditions',
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => WebViewClass(
                                    "Terms & Conditions",
                                    "${GroceryAppConstant.base_url}tc")),
                          );
                        },
                      ),
                      if (islogin == true)
                        _buildCleanMenuItem(
                          icon: Icons.logout_rounded,
                          title: 'Logout',
                          onTap: () async {
                            showDialog(
                              context: context,
                              builder: (context) => AlertDialog(
                                title: Text('Logout'),
                                content: Text('Are you sure you want to logout?'),
                                actions: [
                                  TextButton(
                                    onPressed: () => Navigator.pop(context),
                                    child: Text('Cancel'),
                                  ),
                                  TextButton(
                                    onPressed: () async {
                                      SharedPreferences pref =
                                          await SharedPreferences.getInstance();
                                      await pref.clear();
                                      Navigator.pushAndRemoveUntil(
                                        context,
                                        MaterialPageRoute(
                                            builder: (context) => GroceryApp()),
                                        (route) => false,
                                      );
                                    },
                                    child: Text('Logout',
                                        style: TextStyle(color: Colors.red)),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      SizedBox(height: 8),
                    ],
                  ),
                ),
              ),

              // App Version Footer
              Container(
                padding: EdgeInsets.all(16),
                child: Text(
                  "Version 1.0.0",
                  style: TextStyle(
                    fontSize: 11,
                    color: Colors.grey[500],
                    letterSpacing: 0.5,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Clean Modern Menu Item
  Widget _buildCleanMenuItem({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Row(
            children: [
              // Icon with subtle background
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: GroceryAppColors.tela.withOpacity(0.08),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  icon,
                  color: GroceryAppColors.tela,
                  size: 20,
                ),
              ),
              SizedBox(width: 16),
              // Title
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                    color: Colors.grey[800],
                    letterSpacing: 0.2,
                  ),
                ),
              ),
              // Arrow
              Icon(
                Icons.chevron_right_rounded,
                color: Colors.grey[400],
                size: 24,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget rateUs() {
    return InkWell(
        onTap: () {
          String os = Platform.operatingSystem; //in your code
          if (os == 'android') {
            // LaunchReview.launch(  // Temporarily disabled - package discontinued
            //   androidAppId:
            //       "https://play.google.com/store/apps/details?id=com.chickenista",
            // );
          }
        },
        child: Padding(
          padding: EdgeInsets.fromLTRB(10.0, 12.0, 10.0, 12.0),
          child: Row(
            children: <Widget>[
              Text(
                "Rate Us",
                textAlign: TextAlign.center,
                style: TextStyle(
                    color: Colors.white70,
                    fontSize: 14.0,
                    fontWeight: FontWeight.w400),
              ),
            ],
          ),
        ));
  }

  _shareAndroidApp() {
    GroceryAppConstant.isLogin
        ? Share.share("Hi, Looking for referral bonuses? Download " +
            GroceryAppConstant.appname +
            " app from this link: https://play.google.com/store/apps/details?id=${GroceryAppConstant.packageName}.\n Don't forget to use my referral code: ${mobile}")
        : Share.share("Hi, Looking for referral bonuses? Download " +
            GroceryAppConstant.appname +
            " app from this link: https://play.google.com/store/apps/details?id=${GroceryAppConstant.packageName}");
  }

  _shareIosApp() {
    GroceryAppConstant.isLogin
        ? Share.share("Hi, Looking for referral bonuses? Download " +
            GroceryAppConstant.appname +
            " app from this link: ${GroceryAppConstant.iosAppLink}.\n Don't forget to use my referral code: ${mobile}")
        : Share.share("Hi, Looking for referral bonuses? Download " +
            GroceryAppConstant.appname +
            " app from this link:${GroceryAppConstant.iosAppLink}");
  }
}
