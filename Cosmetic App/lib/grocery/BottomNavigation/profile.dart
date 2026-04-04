import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:royalmart/Auth/signin.dart';
import 'package:royalmart/General/AppConstant.dart';
import 'package:royalmart/dbhelper/CarrtDbhelper.dart' as food;
import 'package:royalmart/grocery/General/AppConstant.dart';

import 'package:royalmart/grocery/dbhelper/CarrtDbhelper.dart' as grocery;
import 'package:royalmart/grocery/screen/MyReview.dart';
import 'package:royalmart/grocery/screen/ShowAddress.dart';
import 'package:royalmart/grocery/screen/active_membership.dart';
import 'package:royalmart/grocery/screen/add_bank_details.dart';
import 'package:royalmart/grocery/screen/changePassword.dart';
import 'package:royalmart/grocery/screen/editprofile.dart';
import 'package:royalmart/grocery/screen/myorder.dart';
import 'package:royalmart/grocery/screen/newWishlist.dart';
import 'package:royalmart/grocery/screen/screen_memebership.dart';
import 'package:royalmart/service_app/dbhelper/CarrtDbhelper.dart' as service;
import 'package:shared_preferences/shared_preferences.dart';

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
  String? mId = "";
  bool? isloginv = false;
  final food.DbProductManager dbmanager1 = new food.DbProductManager();
  final grocery.DbProductManager dbmanager2 = new grocery.DbProductManager();
  final service.DbProductManager dbmanager3 = new service.DbProductManager();

  void gatinfo() async {
    SharedPreferences pref = await SharedPreferences.getInstance();

    isloginv = pref.get("isLogin") as bool?;
    Object? name = pref.get("name");
    Object? email = pref.get("email");
    Object? image = pref.get("pp");
    Object? userid = pref.get("user_id");
    mId = pref.getString("mID");
    log("mid pro" + pref.getString("mID").toString());
    if (isloginv == null) {
      isloginv = false;
    }

    setState(() {
      user_id = userid as String?;
      GroceryAppConstant.name = name.toString();
      GroceryAppConstant.email = email.toString();
      GroceryAppConstant.isLogin = isloginv!;
      GroceryAppConstant.User_ID = userid.toString();
      GroceryAppConstant.image = image.toString();

      // print(Constant.image.length);
      // print(Constant.name.length);
      // print("Constant.name");
    });
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    GroceryAppConstant.isLogin = false;

    gatinfo();
  }

  @override
  Widget build(BuildContext context) {
    print("Constant.check");
    print(GroceryAppConstant.check);
    if (GroceryAppConstant.check) {
      gatinfo();
      setState(() {
        GroceryAppConstant.check = false;
      });
    }

    return Scaffold(
      backgroundColor: Color(0xFFF5F5F5),
      body: CustomScrollView(
        slivers: [
          // Modern App Bar with Profile
          SliverAppBar(
            expandedHeight: 220,
            floating: false,
            pinned: true,
            elevation: 0,
            backgroundColor: GroceryAppColors.tela,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      const Color.fromARGB(255, 232, 69, 134),
                      const Color.fromARGB(255, 229, 66, 115),
                    ],
                  ),
                ),
                child: SafeArea(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(height: 35),
                      // Profile Picture
                      Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.2),
                              blurRadius: 15,
                              offset: Offset(0, 5),
                            ),
                          ],
                        ),
                        child: CircleAvatar(
                          radius: 45,
                          backgroundColor: Colors.white,
                          child: CircleAvatar(
                            radius: 42,
                            backgroundColor: Colors.grey[100],
                            child: ClipOval(
                              child: SizedBox(
                                width: 84,
                                height: 84,
                                child: GroceryAppConstant.image.isEmpty ||
                                        GroceryAppConstant.image.length == 1 ||
                                        GroceryAppConstant.image ==
                                            "https://www.bigwelt.com/manage/uploads/customers/nopp.png"
                                    ? Icon(Icons.person_rounded,
                                        size: 45, color: GroceryAppColors.tela)
                                    : Image.network(
                                        GroceryAppConstant.image,
                                        fit: BoxFit.cover,
                                        errorBuilder:
                                            (context, error, stackTrace) {
                                          return Icon(Icons.person_rounded,
                                              size: 45,
                                              color: GroceryAppColors.tela);
                                        },
                                      ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 10),
                      // User Name
                      Text(
                        GroceryAppConstant.name.isEmpty ||
                                GroceryAppConstant.name.length == 1
                            ? "Guest User"
                            : GroceryAppConstant.name,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 0.5,
                        ),
                      ),
                      if (GroceryAppConstant.isLogin) ...[
                        SizedBox(height: 3),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 30),
                          child: Text(
                            GroceryAppConstant.email,
                            style: TextStyle(
                              color: Colors.white.withOpacity(0.9),
                              fontSize: 12,
                              letterSpacing: 0.3,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          ),

          // Content
          SliverToBoxAdapter(
            child: Column(
              children: [
                SizedBox(height: 20),

                // Quick Actions Grid
                if (GroceryAppConstant.isLogin) _buildQuickActionsGrid(),

                SizedBox(height: 12),

                // Menu Items
                _buildSectionTitle('Account Settings'),
                _buildMenuCard(
                  items: [
                    _MenuItem(
                      icon: Icons.shopping_bag_outlined,
                      title: 'My Orders',
                      color: Colors.orange,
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
                    _MenuItem(
                      icon: Icons.location_on_outlined,
                      title: 'Shipping Address',
                      color: Color(0xFFE91E63),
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
                    _MenuItem(
                      icon: Icons.star_outline_rounded,
                      title: 'My Reviews',
                      color: Colors.amber,
                      onTap: () {
                        if (GroceryAppConstant.isLogin) {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => MyReview()),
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
                  ],
                ),

                SizedBox(height: 12),
                _buildSectionTitle('Profile & Security'),
                _buildMenuCard(
                  items: [
                    _MenuItem(
                      icon: Icons.person_outline_rounded,
                      title: 'Edit Profile',
                      color: GroceryAppColors.tela,
                      onTap: () {
                        if (GroceryAppConstant.isLogin) {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => EditProfilePage(
                                    GroceryAppConstant.User_ID)),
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
                    _MenuItem(
                      icon: Icons.lock_outline_rounded,
                      title: 'Change Password',
                      color: Colors.deepPurple,
                      onTap: () {
                        if (GroceryAppConstant.isLogin) {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => ChangePassword()),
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
                  ],
                ),

                SizedBox(height: 12),
                _buildSectionTitle('Payment & Membership'),
                _buildMenuCard(
                  items: [
                    _MenuItem(
                      icon: Icons.card_membership_outlined,
                      title: 'Membership',
                      color: Colors.green,
                      onTap: () {
                        if (GroceryAppConstant.isLogin) {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => MembershipList(true)),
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
                    _MenuItem(
                      icon: Icons.account_balance_outlined,
                      title: 'Bank Details',
                      color: Colors.indigo,
                      onTap: () {
                        if (GroceryAppConstant.isLogin) {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) =>
                                    AddBankDetails(GroceryAppConstant.User_ID)),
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
                  ],
                ),

                if (GroceryAppConstant.isLogin) ...[
                  SizedBox(height: 20),
                  // Logout Button
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: () => _callLogoutData(),
                        borderRadius: BorderRadius.circular(14),
                        child: Container(
                          padding: EdgeInsets.symmetric(vertical: 16),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(
                              color: Color(0xFFE91E63).withOpacity(0.3),
                              width: 1.5,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Color(0xFFE91E63).withOpacity(0.08),
                                blurRadius: 8,
                                offset: Offset(0, 3),
                              ),
                            ],
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.logout_rounded,
                                color: Color(0xFFE91E63),
                                size: 22,
                              ),
                              SizedBox(width: 10),
                              Text(
                                'Logout',
                                style: TextStyle(
                                  color: Color(0xFFE91E63),
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  letterSpacing: 0.3,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],

                if (!GroceryAppConstant.isLogin) ...[
                  SizedBox(height: 20),
                  // Sign In Button
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => SignInPage()),
                          );
                        },
                        borderRadius: BorderRadius.circular(14),
                        child: Container(
                          padding: EdgeInsets.symmetric(vertical: 16),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                GroceryAppColors.tela,
                                const Color.fromARGB(255, 247, 21, 74),
                              ],
                            ),
                            borderRadius: BorderRadius.circular(14),
                            boxShadow: [
                              BoxShadow(
                                color: GroceryAppColors.tela.withOpacity(0.3),
                                blurRadius: 12,
                                offset: Offset(0, 4),
                              ),
                            ],
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.login_rounded,
                                color: Colors.white,
                                size: 22,
                              ),
                              SizedBox(width: 10),
                              Text(
                                'Sign In to Continue',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 0.3,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],

                SizedBox(height: 30),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActionsGrid() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildQuickAction(
              icon: Icons.edit_outlined,
              label: 'Edit',
              color: GroceryAppColors.tela,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) =>
                          EditProfilePage(GroceryAppConstant.User_ID)),
                );
              },
            ),
            Container(width: 1, height: 40, color: Colors.grey[200]),
            _buildQuickAction(
              icon: Icons.shopping_bag_outlined,
              label: 'Orders',
              color: Colors.orange,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => TrackOrder()),
                );
              },
            ),
            Container(width: 1, height: 40, color: Colors.grey[200]),
            _buildQuickAction(
              icon: Icons.favorite_outline_rounded,
              label: 'Wishlist',
              color: Color(0xFFE91E63),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const NewWishList()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickAction({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: color, size: 24),
            ),
            SizedBox(height: 6),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: Colors.grey[700],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: EdgeInsets.fromLTRB(24, 12, 24, 8),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w700,
          color: Colors.grey[600],
          letterSpacing: 0.5,
        ),
      ),
    );
  }

  Widget _buildMenuCard({required List<_MenuItem> items}) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        children: List.generate(items.length, (index) {
          final item = items[index];
          return Column(
            children: [
              Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: item.onTap,
                  borderRadius: BorderRadius.vertical(
                    top: index == 0 ? Radius.circular(14) : Radius.zero,
                    bottom: index == items.length - 1
                        ? Radius.circular(14)
                        : Radius.zero,
                  ),
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                    child: Row(
                      children: [
                        Container(
                          padding: EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: item.color.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Icon(
                            item.icon,
                            color: item.color,
                            size: 20,
                          ),
                        ),
                        SizedBox(width: 14),
                        Expanded(
                          child: Text(
                            item.title,
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w500,
                              color: Colors.grey[800],
                              letterSpacing: 0.2,
                            ),
                          ),
                        ),
                        Icon(
                          Icons.chevron_right_rounded,
                          color: Colors.grey[400],
                          size: 22,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              if (index < items.length - 1)
                Divider(height: 1, indent: 56, endIndent: 16),
            ],
          );
        }),
      ),
    );
  }

  Future<void> _callLogoutData() async {
    // Clear all user data from SharedPreferences
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.clear();

    // Clear cart data
    await dbmanager1.deleteallProducts();
    await dbmanager2.deleteallProducts();
    await dbmanager3.deleteallProducts();

    // Update app constants
    GroceryAppConstant.isLogin = false;
    GroceryAppConstant.name = "";
    GroceryAppConstant.email = "";
    GroceryAppConstant.User_ID = "";
    GroceryAppConstant.image = "";

    // Navigate to signin page and clear all previous routes
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => SignInPage()),
      (route) => false,
    );
  }
}

// Helper class for menu items
class _MenuItem {
  final IconData icon;
  final String title;
  final Color color;
  final VoidCallback onTap;

  _MenuItem({
    required this.icon,
    required this.title,
    required this.color,
    required this.onTap,
  });
}
