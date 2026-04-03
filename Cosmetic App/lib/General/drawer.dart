import 'dart:io';

import 'package:flutter/material.dart';
import 'package:royalmart/Auth/signin.dart';
import 'package:royalmart/General/AppConstant.dart';
import 'package:royalmart/General/Home.dart';
import 'package:royalmart/dbhelper/database_helper.dart';
import 'package:royalmart/map/mainScreen.dart';
import 'package:royalmart/screen/CustomeOrder.dart';
import 'package:royalmart/screen/choosevendertype.dart';
import 'package:royalmart/screen/coupon_codes.dart';
import 'package:royalmart/screen/myorder.dart';
import 'package:royalmart/screen/newWishlist.dart';
import 'package:royalmart/screen/productlist.dart';
import 'package:royalmart/screen/wallecttransation.dart';
import 'package:royalmart/webview/webview.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:share_plus/share_plus.dart';
// import 'package:webview_flutter/webview_flutter.dart';

class AppDrawer extends StatefulWidget {
  @override
  _AppDrawerState createState() => _AppDrawerState();
}

class _AppDrawerState extends State<AppDrawer> {
  bool islogin = false;
  String? name, email, image, cityname, mobile;
  int? wcount;
  SharedPreferences? pref;
  void gatinfo() async {
    pref = await SharedPreferences.getInstance();
    islogin = pref!.getBool("isLogin")!;
    int? wcount1 = pref!.get("wcount") as int?;
    name = pref!.get("name") as String?;
    email = pref!.get("email") as String?;
    image = pref!.get("pp") as String?;
    cityname = pref!.get("city") as String?;
    mobile = pref!.getString('mobile');
    if (islogin == null) {
      islogin = false;
    }

    // print(islogin);
    setState(() {
      FoodAppConstant.name = name ?? "";
      FoodAppConstant.email = email ?? "";
      islogin == null
          ? FoodAppConstant.isLogin = false
          : FoodAppConstant.isLogin = islogin;
      FoodAppConstant.image = image ?? "";
      print(FoodAppConstant.image);
      FoodAppConstant.citname = cityname ?? "";
      // print( Constant.image.length);
      wcount = wcount1;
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
                                              color: FoodAppColors.white,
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
      backgroundColor: Color(0xFFF8F9FA),
      child: Column(
        children: <Widget>[
          // Modern Header with Gradient
          Container(
            height: 240,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFF2E8B57),
                  Color(0xFF20B2AA),
                ],
              ),
            ),
            child: SafeArea(
              child: Padding(
                padding: EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 20),

                    // Profile Avatar
                    Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(40),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 10,
                            offset: Offset(0, 5),
                          ),
                        ],
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(40),
                        child: FoodAppConstant.image == null ||
                                FoodAppConstant.image.length <= 1 ||
                                FoodAppConstant.image ==
                                    "https://www.bigwelt.com/manage/uploads/customers/nopp.png"
                            ? Container(
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [
                                      Color(0xFF2E8B57).withOpacity(0.3),
                                      Color(0xFF20B2AA).withOpacity(0.3),
                                    ],
                                  ),
                                ),
                                child: Icon(
                                  Icons.person,
                                  size: 40,
                                  color: Color(0xFF2E8B57),
                                ),
                              )
                            : Image.network(
                                FoodAppConstant.image,
                                fit: BoxFit.cover,
                              ),
                      ),
                    ),

                    SizedBox(height: 15),

                    // User Name
                    Text(
                      islogin ? FoodAppConstant.name : "Welcome Guest",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),

                    SizedBox(height: 5),

                    // User Email
                    Text(
                      islogin
                          ? FoodAppConstant.email
                          : "Sign in to access more features",
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.white.withOpacity(0.9),
                      ),
                    ),

                    SizedBox(height: 10),

                    // App Title
                    Container(
                      padding:
                          EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Text(
                        'GROCERY MART',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                          letterSpacing: 1,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Menu Items
          Expanded(
            child: ListView(
              padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              children: <Widget>[
                _buildMenuItem(
                  icon: Icons.home_outlined,
                  title: 'Home',
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => MyApp1()),
                    );
                  },
                ),

                _buildMenuItem(
                  icon: Icons.shopping_bag_outlined,
                  title: 'My Orders',
                  onTap: () {
                    Navigator.pop(context);
                    if (FoodAppConstant.isLogin) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => TrackOrder()),
                      );
                    } else {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => SignInPage()),
                      );
                    }
                  },
                ),

                _buildMenuItem(
                  icon: Icons.local_offer_outlined,
                  title: 'Coupon Codes',
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => CouponCodes()),
                    );
                  },
                ),

                _buildMenuItem(
                  icon: Icons.account_balance_wallet_outlined,
                  title: 'My Wallet',
                  onTap: () {
                    Navigator.pop(context);
                    if (FoodAppConstant.isLogin) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => WalltReport()),
                      );
                    } else {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => SignInPage()),
                      );
                    }
                  },
                ),

                _buildMenuItem(
                  icon: Icons.monetization_on_outlined,
                  title: 'My Earnings',
                  onTap: () {
                    Navigator.pop(context);
                    if (FoodAppConstant.isLogin) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => WebViewClass(
                            "My Earnings",
                            "${FoodAppConstant.base_url}Api_earnings.php?username=$mobile&shop_id=${FoodAppConstant.Shop_id}",
                          ),
                        ),
                      );
                    } else {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => SignInPage()),
                      );
                    }
                  },
                ),

                _buildMenuItem(
                  icon: Icons.headset_mic_outlined,
                  title: 'Contact Us',
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => CustomeOrder()),
                    );
                  },
                ),

                _buildMenuItem(
                  icon: Icons.privacy_tip_outlined,
                  title: 'Privacy Policy',
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => WebViewClass(
                          "Privacy Policy",
                          FoodAppConstant.base_url + "pp",
                        ),
                      ),
                    );
                  },
                ),

                _buildMenuItem(
                  icon: Icons.description_outlined,
                  title: 'Terms & Conditions',
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => WebViewClass(
                          "Terms & Conditions",
                          FoodAppConstant.base_url + "tc",
                        ),
                      ),
                    );
                  },
                ),

                _buildMenuItem(
                  icon: Icons.help_outline,
                  title: 'FAQ',
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => WebViewClass(
                          "FAQ",
                          FoodAppConstant.base_url + "faq",
                        ),
                      ),
                    );
                  },
                ),

                _buildMenuItem(
                  icon: Icons.share_outlined,
                  title: 'Refer & Earn',
                  onTap: () {
                    Navigator.pop(context);
                    if (Platform.isAndroid) {
                      _shareAndroidApp();
                    } else {
                      _shareIosApp();
                    }
                  },
                ),

                SizedBox(height: 20),

                // Login/Logout Button
                if (!FoodAppConstant.isLogin)
                  Container(
                    margin: EdgeInsets.symmetric(horizontal: 10),
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context);
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => SignInPage()),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xFF2E8B57),
                        foregroundColor: Colors.white,
                        padding: EdgeInsets.symmetric(vertical: 15),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(25),
                        ),
                        elevation: 3,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.login, size: 20),
                          SizedBox(width: 8),
                          Text(
                            'Sign In',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                if (FoodAppConstant.isLogin)
                  Container(
                    margin: EdgeInsets.symmetric(horizontal: 10),
                    child: ElevatedButton(
                      onPressed: () async {
                        Navigator.pop(context);
                        _callLogoutData();
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.greenAccent[400],
                        foregroundColor: Colors.white,
                        padding: EdgeInsets.symmetric(vertical: 15),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(25),
                        ),
                        elevation: 3,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.logout, size: 20),
                          SizedBox(width: 8),
                          Text(
                            'Sign Out',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                SizedBox(height: 20),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuItem({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 3),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 5,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: ListTile(
        onTap: onTap,
        leading: Container(
          padding: EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Color(0xFF2E8B57).withOpacity(0.1),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(
            icon,
            color: Color(0xFF2E8B57),
            size: 22,
          ),
        ),
        title: Text(
          title,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: Colors.grey[800],
          ),
        ),
        trailing: Icon(
          Icons.arrow_forward_ios,
          color: Colors.grey[400],
          size: 16,
        ),
        contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
        ),
      ),
    );
  }

  Future<void> _callLogoutData() async {
    SharedPreferences pref = await SharedPreferences.getInstance();
    pref.clear();
    FoodAppConstant.isLogin = false;
    FoodAppConstant.email = " ";
    FoodAppConstant.name = " ";
    FoodAppConstant.image = " ";
    pref.setString("pp", " ");
    pref.setString("email", " ");
    pref.setString("name", " ");
    pref.setBool("isLogin", false);
    Navigator.push(
        context, MaterialPageRoute(builder: (context) => SignInPage()));
  }

  _shareAndroidApp() {
    FoodAppConstant.isLogin
        ? Share.share("Hi, Looking for referral bonuses? Download " +
            FoodAppConstant.appname +
            " app from this link: https://play.google.com/store/apps/details?id=${FoodAppConstant.packageName}.\n Don't forget to use my referral code: ${mobile}")
        : Share.share("Hi, Looking for referral bonuses? Download " +
            FoodAppConstant.appname +
            " app from this link: https://play.google.com/store/apps/details?id=${FoodAppConstant.packageName}");
  }

  _shareIosApp() {
    FoodAppConstant.isLogin
        ? Share.share("Hi, Looking for referral bonuses? Download " +
            FoodAppConstant.appname +
            " app from this link: ${FoodAppConstant.iosAppLink}.\n Don't forget to use my referral code: ${mobile}")
        : Share.share("Hi, Looking for referral bonuses? Download " +
            FoodAppConstant.appname +
            " app from this link:${FoodAppConstant.iosAppLink}");
  }
}
