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

class AppDrawer extends StatefulWidget {
  @override
  _AppDrawerState createState() => _AppDrawerState();
}

class _AppDrawerState extends State<AppDrawer> {
  bool islogin = false;
  String? name, email, image, cityname, mobile;
  SharedPreferences? pref;

  void gatinfo() async {
    pref = await SharedPreferences.getInstance();
    islogin = pref!.getBool("isLogin") ?? false;
    name = pref!.getString("name");
    email = pref!.getString("email");
    image = pref!.getString("pp");
    cityname = pref!.getString("city");
    mobile = pref!.getString('mobile');

    setState(() {
      FoodAppConstant.name = name ?? "";
      FoodAppConstant.email = email ?? "";
      FoodAppConstant.isLogin = islogin;
      FoodAppConstant.image = image ?? "";
      FoodAppConstant.citname = cityname ?? "";
    });
  }

  @override
  void initState() {
    super.initState();
    gatinfo();
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Colors.white,
      child: Column(
        children: <Widget>[
          // Premium Header with "Beauty Haven" branding
          _buildHeader(),

          // Menu Items
          Expanded(
            child: ListView(
              padding: EdgeInsets.symmetric(horizontal: 12, vertical: 15),
              children: <Widget>[
                _buildMenuItem(
                  icon: Icons.home_rounded,
                  title: 'Home',
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => MyApp1()));
                  },
                ),
                _buildMenuItem(
                  icon: Icons.shopping_bag_rounded,
                  title: 'My Orders',
                  onTap: () {
                    Navigator.pop(context);
                    if (islogin) {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => TrackOrder()));
                    } else {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => SignInPage()));
                    }
                  },
                ),
                _buildMenuItem(
                  icon: Icons.local_offer_rounded,
                  title: 'Coupon Codes',
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.push(context, MaterialPageRoute(builder: (context) => CouponCodes()));
                  },
                ),
                _buildMenuItem(
                  icon: Icons.account_balance_wallet_rounded,
                  title: 'My Wallet',
                  onTap: () {
                    Navigator.pop(context);
                    if (islogin) {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => WalltReport()));
                    } else {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => SignInPage()));
                    }
                  },
                ),
                _buildMenuItem(
                  icon: Icons.support_agent_rounded,
                  title: 'Contact Us',
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.push(context, MaterialPageRoute(builder: (context) => CustomeOrder()));
                  },
                ),
                
                Divider(height: 30, thickness: 1, color: Colors.grey[100]),
                
                _buildMenuItem(
                  icon: Icons.share_rounded,
                  title: 'Refer & Earn',
                  onTap: () {
                    Navigator.pop(context);
                    _shareApp();
                  },
                ),
                _buildMenuItem(
                  icon: Icons.policy_rounded,
                  title: 'Privacy Policy',
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.push(context, MaterialPageRoute(builder: (context) => WebViewClass("Privacy Policy", "${FoodAppConstant.base_url}pp")));
                  },
                ),
                
                SizedBox(height: 20),
                
                // Login/Logout Button
                _buildAuthButton(),
              ],
            ),
          ),
          
          // Footer
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Text(
              "Version 2.0.1",
              style: TextStyle(color: Colors.grey[400], fontSize: 12),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(20, 60, 20, 30),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [FoodAppColors.tela, FoodAppColors.telamoredeep],
        ),
        borderRadius: BorderRadius.only(
          bottomRight: Radius.circular(50),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 70,
            height: 70,
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white.withOpacity(0.5), width: 2),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(35),
              child: (image != null && image!.isNotEmpty && image != "https://www.bigwelt.com/manage/uploads/customers/nopp.png")
                  ? Image.network(image!, fit: BoxFit.cover)
                  : Icon(Icons.person_rounded, size: 40, color: FoodAppColors.tela),
            ),
          ),
          SizedBox(height: 15),
          Text(
            islogin ? (name ?? "User") : "Welcome Guest",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          Text(
            islogin ? (email ?? "") : "Sign in to explore Beauty Haven",
            style: TextStyle(fontSize: 13, color: Colors.white.withOpacity(0.8)),
          ),
          SizedBox(height: 15),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.1),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              "BEAUTY HAVEN",
              style: TextStyle(fontSize: 10, fontWeight: FontWeight.w900, color: Colors.white, letterSpacing: 1.5),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuItem({required IconData icon, required String title, required VoidCallback onTap}) {
    return ListTile(
      onTap: onTap,
      leading: Icon(icon, color: Colors.grey[600], size: 22),
      title: Text(
        title,
        style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500, color: Colors.grey[800]),
      ),
      trailing: Icon(Icons.arrow_forward_ios_rounded, size: 14, color: Colors.grey[300]),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      contentPadding: EdgeInsets.symmetric(horizontal: 15, vertical: 0),
    );
  }

  Widget _buildAuthButton() {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 10),
      child: ElevatedButton(
        onPressed: () {
          Navigator.pop(context);
          if (islogin) {
            _logout();
          } else {
            Navigator.push(context, MaterialPageRoute(builder: (context) => SignInPage()));
          }
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: islogin ? Colors.grey[100] : FoodAppColors.tela,
          foregroundColor: islogin ? Colors.red[400] : Colors.white,
          elevation: 0,
          padding: EdgeInsets.symmetric(vertical: 15),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(islogin ? Icons.logout_rounded : Icons.login_rounded, size: 20),
            SizedBox(width: 8),
            Text(
              islogin ? 'Sign Out' : 'Sign In',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }

  void _logout() async {
    SharedPreferences pref = await SharedPreferences.getInstance();
    await pref.clear();
    setState(() {
      islogin = false;
      FoodAppConstant.isLogin = false;
    });
    Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => SignInPage()));
  }

  void _shareApp() {
    String link = Platform.isAndroid 
        ? "https://play.google.com/store/apps/details?id=${FoodAppConstant.packageName}"
        : FoodAppConstant.iosAppLink;
    
    Share.share("Experience Beauty Haven! Download now: $link");
  }
}
