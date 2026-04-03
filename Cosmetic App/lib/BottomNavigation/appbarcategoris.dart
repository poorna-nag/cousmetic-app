import 'package:flutter/material.dart';
import 'package:royalmart/grocery/General/AppConstant.dart';

class CustomAppBar extends PreferredSize {
  final double height;

  CustomAppBar(
      {this.height = kToolbarHeight,
      required super.child,
      required super.preferredSize});

  @override
  Size get preferredSize => Size.fromHeight(height);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: preferredSize.height,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            GroceryAppColors.tela.withOpacity(0.1), // Light Pink
            Colors.white,
          ],
        ),
      ),
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(30),
          boxShadow: [
            BoxShadow(
              color: GroceryAppColors.tela.withOpacity(0.15),
              blurRadius: 12,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: TextField(
          style: TextStyle(
            color: GroceryAppColors.black,
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
          decoration: InputDecoration(
            hintText: 'Search for beauty products...',
            hintStyle: TextStyle(
              color: Colors.grey[400],
              fontSize: 14,
              fontWeight: FontWeight.w400,
            ),
            prefixIcon: Container(
              padding: EdgeInsets.all(10),
              child: Icon(
                Icons.search,
                color: GroceryAppColors.tela, // Pink icon
                size: 24,
              ),
            ),
            suffixIcon: Container(
              margin: EdgeInsets.only(right: 8),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    const Color.fromARGB(255, 232, 106, 148), // Pink
                    const Color.fromARGB(255, 237, 106, 158), // Purple
                  ],
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: IconButton(
                onPressed: () {},
                icon: Icon(
                  Icons.tune,
                  color: Colors.white,
                  size: 20,
                ),
                tooltip: 'Filters',
              ),
            ),
            border: InputBorder.none,
            contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          ),
        ),
      ),
    );
  }
}
