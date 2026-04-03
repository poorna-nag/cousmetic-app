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
      margin: EdgeInsets.symmetric(horizontal: 10.0, vertical: 10),
      height: preferredSize.height,
      alignment: Alignment.center,
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 10.0, vertical: 10),
        padding: EdgeInsets.symmetric(
          vertical: 10,
          horizontal: 10,
        ),
        child: Material(
          color: Colors.white,
          elevation: 0.0,
          shape: RoundedRectangleBorder(
            side: BorderSide(
              color: GroceryAppColors.tela.withOpacity(0.3),
              width: 2,
            ),
            borderRadius: BorderRadius.all(
              Radius.circular(30),
            ),
          ),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: () {},
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    GroceryAppColors.tela.withOpacity(0.03),
                    Colors.white,
                  ],
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                ),
              ),
              child: Padding(
                padding: EdgeInsets.only(top: 5.0),
                child: TextField(
                  style: TextStyle(
                    color: GroceryAppColors.tela,
                    fontWeight: FontWeight.w500,
                  ),
                  decoration: InputDecoration(
                    hintText: 'Search for beauty products...',
                    hintStyle: TextStyle(
                      color: GroceryAppColors.tela.withOpacity(0.5),
                      fontSize: 14,
                    ),
                    prefixIcon: Container(
                      padding: EdgeInsets.all(12),
                      child: ShaderMask(
                        shaderCallback: (bounds) => LinearGradient(
                          colors: [
                            const Color.fromARGB(255, 233, 66, 144),
                            const Color.fromARGB(255, 235, 68, 135),
                          ],
                        ).createShader(bounds),
                        child: Icon(
                          Icons.search,
                          color: Colors.white,
                          size: 24,
                        ),
                      ),
                    ),
                    suffixIcon: Container(
                      padding: EdgeInsets.all(12),
                      child: ShaderMask(
                        shaderCallback: (bounds) => LinearGradient(
                          colors: [
                            const Color.fromARGB(255, 220, 56, 144),
                            const Color.fromARGB(255, 222, 70, 138),
                          ],
                        ).createShader(bounds),
                        child: Icon(
                          Icons.tune,
                          color: Colors.white,
                          size: 20,
                        ),
                      ),
                    ),
                    border: InputBorder.none,
                    contentPadding:
                        EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
