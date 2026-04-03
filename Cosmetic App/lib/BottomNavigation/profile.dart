import 'package:flutter/material.dart';
import 'package:royalmart/Auth/signin.dart';
import 'package:royalmart/General/AppConstant.dart';
import 'package:royalmart/grocery/General/AppConstant.dart';
import 'package:royalmart/screen/MyReview.dart';
import 'package:royalmart/screen/ShowAddress.dart';
import 'package:royalmart/screen/editprofile.dart';
import 'package:royalmart/screen/myorder.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:royalmart/service_app/dbhelper/CarrtDbhelper.dart' as service;
import 'package:royalmart/grocery/dbhelper/CarrtDbhelper.dart' as grocery;
import 'package:royalmart/dbhelper/CarrtDbhelper.dart' as food;

class ProfileView extends StatefulWidget {
  final Function? changeView;

  const ProfileView({Key? key, this.changeView}) : super(key: key);

  @override
  _ProfileViewState createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView> {
  String? name = "";

  String? image;
  String? email = "";
  String? user_id = "";
  bool? isloginv = false;
  final food.DbProductManager dbmanager1 = new food.DbProductManager();
  final grocery.DbProductManager dbmanager2 = new grocery.DbProductManager();
  final service.DbProductManager dbmanager3 = new service.DbProductManager();

  void gatinfo() async {
    SharedPreferences pref = await SharedPreferences.getInstance();

    isloginv = pref.get("isLogin") as bool?;
    name = pref.get("name") as String?;
    email = pref.get("email") as String?;
    Object? image = pref.get("pp");
    String? userid = pref.get("user_id") as String?;
    if (isloginv == null) {
      isloginv = false;
    }

    setState(() {
      user_id = userid;
      FoodAppConstant.name = name ?? "";
      FoodAppConstant.email = email ?? "";
      FoodAppConstant.isLogin = isloginv!;
      FoodAppConstant.User_ID = userid ?? "";
      FoodAppConstant.image = image.toString();
      // print( "image " +Constant.image);

      // print(Constant.image.length);
      // print(Constant.name.length);
      // print("Constant.name");
    });
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    FoodAppConstant.isLogin = false;

    gatinfo();
  }

  @override
  Widget build(BuildContext context) {
    print("Constant.check");
    print(FoodAppConstant.check);
    if (FoodAppConstant.check) {
      gatinfo();
      setState(() {
        FoodAppConstant.check = false;
      });
    }
    //
    return Scaffold(
      backgroundColor: GroceryAppColors.tela.withOpacity(0.05),
      body: ListView(
        children: <Widget>[
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              // Header Section with Gradient
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      const Color.fromARGB(255, 219, 58, 90),
                      const Color.fromARGB(255, 255, 64, 166),
                    ],
                  ),
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(30),
                    bottomRight: Radius.circular(30),
                  ),
                ),
                padding: EdgeInsets.only(top: 50, bottom: 30),
                child: Column(
                  children: <Widget>[
                    // Profile Picture with Gradient Border
                    Container(
                      padding: EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: LinearGradient(
                          colors: [
                            Colors.white.withOpacity(0.8),
                            Colors.white.withOpacity(0.4),
                          ],
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.2),
                            blurRadius: 15,
                            offset: Offset(0, 8),
                          ),
                        ],
                      ),
                      child: CircleAvatar(
                        radius: 50,
                        backgroundColor: Colors.white,
                        child: ClipOval(
                          child: SizedBox(
                            width: 120.0,
                            height: 120.0,
                            child: FoodAppConstant.image == null
                                ? Image.asset(
                                    'assets/images/logo.png',
                                  )
                                : FoodAppConstant.image ==
                                        'https://www.bigwelt.com/manage/uploads/customers/nopp.png'
                                    ? Image.asset(
                                        'assets/images/logo.png',
                                      )
                                    : Image.network(FoodAppConstant.image,
                                        fit: BoxFit.fill),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 16),
                    // Name
                    Text(
                      FoodAppConstant.name == null
                          ? "Hello Guest"
                          : FoodAppConstant.name.length == 1
                              ? "Hello Guest"
                              : FoodAppConstant.name,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 0.5,
                      ),
                    ),
                    SizedBox(height: 8),
                    // Email or Login Button
                    FoodAppConstant.isLogin
                        ? Text(
                            FoodAppConstant.email == null
                                ? " "
                                : FoodAppConstant.email,
                            style: TextStyle(
                              color: Colors.white.withOpacity(0.9),
                              fontWeight: FontWeight.w500,
                              fontSize: 14,
                            ),
                          )
                        : InkWell(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => SignInPage()),
                              );
                            },
                            child: Container(
                              margin: EdgeInsets.only(top: 8),
                              padding: EdgeInsets.symmetric(
                                  horizontal: 24, vertical: 10),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(20),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.1),
                                    blurRadius: 8,
                                    offset: Offset(0, 4),
                                  ),
                                ],
                              ),
                              child: Text(
                                "Login to Continue",
                                style: TextStyle(
                                  color: GroceryAppColors.tela,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                            ),
                          ),
                  ],
                ),
              ),
              SizedBox(height: 20),
              // Menu Items
              _buildModernMenuItem(
                context: context,
                icon: Icons.shopping_bag_outlined,
                title: 'My Orders',
                onTap: () {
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
              _buildModernMenuItem(
                context: context,
                icon: Icons.location_on_outlined,
                title: 'Shipping Address',
                onTap: () {
                  if (FoodAppConstant.isLogin) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => ShowAddress("1")),
                    );
                  } else {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => SignInPage()),
                    );
                  }
                },
              ),
              _buildModernMenuItem(
                context: context,
                icon: Icons.star_outline_rounded,
                title: 'My Reviews',
                onTap: () {
                  if (FoodAppConstant.isLogin) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => MyReview()),
                    );
                  } else {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => SignInPage()),
                    );
                  }
                },
              ),
              _buildModernMenuItem(
                context: context,
                icon: Icons.person_outline_rounded,
                title: 'Update Profile',
                onTap: () {
                  if (FoodAppConstant.isLogin) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => EditProfilePage(user_id ?? "")),
                    );
                  } else {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => SignInPage()),
                    );
                  }
                },
              ),
              FoodAppConstant.isLogin
                  ? _buildModernMenuItem(
                      context: context,
                      icon: Icons.exit_to_app_rounded,
                      title: 'Logout',
                      isLogout: true,
                      onTap: () {
                        _callLogoutData();
                      },
                    )
                  : _buildModernMenuItem(
                      context: context,
                      icon: Icons.login_rounded,
                      title: 'Login',
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => SignInPage()),
                        );
                      },
                    ),
              SizedBox(height: 20),
            ],
          )
        ],
      ),
    );
  }

  // Helper method for modern menu items
  Widget _buildModernMenuItem({
    required BuildContext context,
    required IconData icon,
    required String title,
    required VoidCallback onTap,
    bool isLogout = false,
  }) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: GroceryAppColors.tela.withOpacity(0.08),
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 18),
            child: Row(
              children: [
                Container(
                  padding: EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: isLogout
                          ? [
                              Colors.red.withOpacity(0.15),
                              Colors.red.withOpacity(0.15),
                            ]
                          : [
                              const Color.fromARGB(255, 246, 80, 133).withOpacity(0.15),
                              const Color.fromARGB(255, 237, 106, 158).withOpacity(0.15),
                            ],
                    ),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    icon,
                    color: isLogout ? Colors.red : GroceryAppColors.tela,
                    size: 24,
                  ),
                ),
                SizedBox(width: 16),
                Expanded(
                  child: Text(
                    title,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: isLogout ? Colors.red : GroceryAppColors.black,
                    ),
                  ),
                ),
                Icon(
                  Icons.arrow_forward_ios,
                  size: 16,
                  color: Colors.grey[400],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _callLogoutData() async {
    SharedPreferences pref = await SharedPreferences.getInstance();
    FoodAppConstant.isLogin = false;
    FoodAppConstant.email = " ";
    FoodAppConstant.name = " ";
    FoodAppConstant.image = " ";

    pref.setString("pp", " ");
    pref.setString("email", " ");
    pref.setString("name", " ");
    pref.setBool("isLogin", false);
    dbmanager1.deleteallProducts();
    dbmanager2.deleteallProducts();

    dbmanager3.deleteallProducts();
    Navigator.push(
        context, MaterialPageRoute(builder: (context) => SignInPage()));
  }
}
