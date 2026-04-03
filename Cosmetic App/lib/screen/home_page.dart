import 'dart:io';

import 'package:flutter/material.dart';
import 'package:royalmart/BottomNavigation/profile.dart';
import 'package:royalmart/General/AppConstant.dart';
import 'package:royalmart/General/drawer.dart';
import 'package:royalmart/screen/myorder.dart';
import 'package:royalmart/screen/vendor_categories.dart';
import 'package:royalmart/screen/wallecttransation.dart';
import 'package:royalmart/service_app/General/AppConstant.dart';
import 'package:royalmart/grocery/General/AppConstant.dart';

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final GlobalKey<ScaffoldState> _scaffoldKey = new GlobalKey<ScaffoldState>();
  List<Widget> pages = [
    VendorCategories(),
    TrackOrder(),
    WalltReport(),
    ProfileView(),
  ];
  int _selectedIndex = 0;
  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        // drawer is open then first close it
        if (_scaffoldKey.currentState!.isDrawerOpen) {
          Navigator.of(context).pop();
          return false;
        } else {
          showDialog<bool>(
              context: context,
              builder: (c) => AlertDialog(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    title: Text(
                      'Warning',
                      style: TextStyle(
                        color: GroceryAppColors.telamoredeep,
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                      ),
                    ),
                    content: Text(
                      'Do you really want to exit?',
                      style: TextStyle(
                        color: Colors.black87,
                        fontSize: 16,
                      ),
                    ),
                    actions: [
                      TextButton(
                        child: Text(
                          'No',
                          style: TextStyle(
                            color: Colors.grey[600],
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        onPressed: () => Navigator.pop(c, false),
                      ),
                      Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                               const Color.fromARGB(255, 214, 100, 149),
                 const Color.fromARGB(255, 234, 110, 155),
                            ],
                          ),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: TextButton(
                          child: Text(
                            'Yes',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          onPressed: () => {
                            exit(0),
                          },
                        ),
                      ),
                    ],
                  ));
        }
        // we can now close the app.
        return true;
      },
      child: Scaffold(
        key: _scaffoldKey,
        backgroundColor: Colors.grey[50],
        appBar: AppBar(
          elevation: 0,
          flexibleSpace: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  const Color.fromARGB(255, 214, 100, 149),
                 const Color.fromARGB(255, 234, 110, 155),
                ],
              ),
            ),
          ),
          leading: Container(
            margin: EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: IconButton(
              icon: Icon(Icons.menu, color: Colors.white, size: 22),
              onPressed: () {
                _scaffoldKey.currentState!.openDrawer();
              },
            ),
          ),
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                FoodAppConstant.appname,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                  color: Colors.white,
                  letterSpacing: 0.5,
                ),
              ),
              Text(
                FoodAppConstant.appSubtitle,
                style: TextStyle(
                  fontSize: 11,
                  color: Colors.white.withOpacity(0.92),
                  letterSpacing: 0.4,
                ),
              ),
            ],
          ),
          actions: [
            Stack(
              children: [
                Container(
                  margin: EdgeInsets.only(right: 8, top: 8, bottom: 8),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: IconButton(
                    icon: Icon(Icons.shopping_cart_outlined,
                        color: Colors.white, size: 22),
                    onPressed: () {
                      // Navigate to cart
                    },
                  ),
                ),
                Positioned(
                  right: 12,
                  top: 10,
                  child: Container(
                    padding: EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                      boxShadow: [
                        BoxShadow(
                          color: GroceryAppColors.tela.withOpacity(0.3),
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
                      '0',
                      style: TextStyle(
                        color: GroceryAppColors.tela,
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
        drawer: Drawer(
          child: AppDrawer(),
        ),
        bottomNavigationBar: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: GroceryAppColors.tela.withOpacity(0.1),
                blurRadius: 20,
                offset: Offset(0, -5),
              ),
            ],
          ),
          child: BottomNavigationBar(
            backgroundColor: Colors.white,
            elevation: 0,
            items: [
              BottomNavigationBarItem(
                icon: Icon(
                  _selectedIndex == 0 ? Icons.home : Icons.home_outlined,
                ),
                label: 'Home',
              ),
              BottomNavigationBarItem(
                icon: Icon(
                  _selectedIndex == 1
                      ? Icons.shopping_bag
                      : Icons.shopping_bag_outlined,
                ),
                label: 'Orders',
              ),
              BottomNavigationBarItem(
                icon: Icon(
                  _selectedIndex == 2
                      ? Icons.account_balance_wallet
                      : Icons.account_balance_wallet_outlined,
                ),
                label: 'Wallet',
              ),
              BottomNavigationBarItem(
                icon: Icon(
                  _selectedIndex == 3 ? Icons.menu_open : Icons.menu,
                ),
                label: 'More',
              ),
            ],
            selectedItemColor: GroceryAppColors.tela,
            unselectedItemColor: Colors.grey[400],
            selectedLabelStyle: TextStyle(
              color: GroceryAppColors.tela,
              fontWeight: FontWeight.bold,
              fontSize: 12,
            ),
            unselectedLabelStyle: TextStyle(
              color: Colors.grey[400],
              fontSize: 12,
            ),
            currentIndex: _selectedIndex,
            showSelectedLabels: true,
            showUnselectedLabels: true,
            type: BottomNavigationBarType.fixed,
            onTap: changeIndex,
          ),
        ),
        body: pages[_selectedIndex],
      ),
    );
  }

  void changeIndex(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }
}
