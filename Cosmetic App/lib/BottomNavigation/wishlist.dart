import 'package:flutter/material.dart';
import 'package:royalmart/Auth/signin.dart';
import 'package:royalmart/General/AppConstant.dart' hide showLongToast;
import 'package:royalmart/grocery/General/AppConstant.dart';
import 'package:royalmart/StyleDecoration/styleDecoration.dart';
import 'package:royalmart/dbhelper/CarrtDbhelper.dart';
import 'package:royalmart/screen/ShowAddress.dart';
import 'package:shared_preferences/shared_preferences.dart';

class WishList extends StatefulWidget {
  @override
  WishlistState createState() => WishlistState();
}

class WishlistState extends State<WishList> {
  final DbProductManager dbmanager = new DbProductManager();
  static List<ProductsCart>? prodctlist1;
  double totalamount = 0;
  bool islogin = false;

  void gatinfo() async {
    SharedPreferences pref = await SharedPreferences.getInstance();
    islogin = pref.getBool("isLogin") ?? false;
    setState(() {
      FoodAppConstant.isLogin = islogin;
    });
  }

  @override
  void initState() {
    super.initState();
    gatinfo();
    _refreshCart();
  }

  void _refreshCart() {
    totalamount = 0;
    dbmanager.getProductList().then((usersFromServe) {
      if (this.mounted) {
        setState(() {
          prodctlist1 = usersFromServe;
          for (var i = 0; i < prodctlist1!.length; i++) {
            totalamount = totalamount + double.parse(prodctlist1![indexValue(i)].pprice ?? "0");
          }
          FoodAppConstant.totalAmount = totalamount;
          FoodAppConstant.itemcount = prodctlist1!.length;
        });
      }
    });
  }
  
  int indexValue(int i) => i; // Helper for readability in loop

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFFDF2F5), // Light pinkish background
      body: SafeArea(
        child: Column(
          children: <Widget>[
            _buildHeader(),
            _buildSubHeader(),
            Expanded(
              child: prodctlist1 == null || prodctlist1!.isEmpty
                  ? _buildEmptyState()
                  : ListView.builder(
                      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                      itemCount: prodctlist1!.length,
                      itemBuilder: (BuildContext context, int index) {
                        ProductsCart item = prodctlist1![index];
                        return _buildCartItem(item, index);
                      },
                    ),
            ),
            if (prodctlist1 != null && prodctlist1!.isNotEmpty) _buildFooter(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(30),
          bottomRight: Radius.circular(30),
        ),
        boxShadow: [
          BoxShadow(
            color: FoodAppColors.tela.withOpacity(0.1),
            blurRadius: 15,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: FoodAppColors.tela.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(Icons.shopping_bag_rounded, color: FoodAppColors.tela, size: 24),
          ),
          SizedBox(width: 15),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "My Basket",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                  letterSpacing: 0.5,
                ),
              ),
              Text(
                "Beauty Haven Essentials",
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey[500],
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSubHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 15, 20, 5),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            "${prodctlist1?.length ?? 0} Items Selected",
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Colors.grey[700],
            ),
          ),
          if (prodctlist1 != null && prodctlist1!.isNotEmpty)
          TextButton(
            onPressed: () {
              // Implementation for Clear All if needed
            },
            child: Text(
              "Clear All",
              style: TextStyle(color: FoodAppColors.tela, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCartItem(ProductsCart item, int index) {
    return Container(
      margin: EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: IntrinsicHeight(
          child: Row(
            children: [
              // Product Image
              Container(
                width: 100,
                padding: EdgeInsets.all(12),
                child: Hero(
                  tag: 'product_${item.id}',
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(15),
                    child: item.pimage != null
                        ? Image.network(
                            FoodAppConstant.Product_Imageurl + item.pimage!,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) => 
                                Image.asset('assets/images/logo.png', fit: BoxFit.cover),
                          )
                        : Image.asset('assets/images/logo.png', fit: BoxFit.cover),
                  ),
                ),
              ),
              
              // Product Info
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(0, 15, 15, 15),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Text(
                              item.pname ?? "Product Name",
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                                color: Colors.black87,
                              ),
                            ),
                          ),
                          InkWell(
                            onTap: () => _removeItem(item, index),
                            child: Container(
                              padding: EdgeInsets.all(4),
                              decoration: BoxDecoration(
                                color: Colors.grey[100],
                                shape: BoxShape.circle,
                              ),
                              child: Icon(Icons.close, size: 16, color: Colors.grey[600]),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 5),
                      Text(
                        "${item.pcolor != null && item.pcolor!.isNotEmpty ? 'Color: ${item.pcolor} | ' : ''}Size: ${item.psize ?? 'Standard'}",
                        style: TextStyle(fontSize: 12, color: Colors.grey[500]),
                      ),
                      Spacer(),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            '\u{20B9}${double.parse(item.pprice ?? "0").toStringAsFixed(2)}',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w900,
                              color: FoodAppColors.tela,
                            ),
                          ),
                          _buildQuantityController(item, index),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildQuantityController(ProductsCart item, int index) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildQtyBtn(Icons.remove, () => _updateQuantity(item, index, -1)),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Text(
              '${item.quantity ?? 1}',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
            ),
          ),
          _buildQtyBtn(Icons.add, () => _updateQuantity(item, index, 1)),
        ],
      ),
    );
  }

  Widget _buildQtyBtn(IconData icon, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(6),
        decoration: BoxDecoration(
          color: icon == Icons.add ? FoodAppColors.tela : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(
          icon,
          size: 16,
          color: icon == Icons.add ? Colors.white : Colors.grey[700],
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            height: 200,
            width: 200,
            decoration: BoxDecoration(
              color: FoodAppColors.tela.withOpacity(0.05),
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.shopping_basket_outlined, size: 100, color: FoodAppColors.tela.withOpacity(0.5)),
          ),
          SizedBox(height: 30),
          Text(
            "Your basket is empty",
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.black87),
          ),
          SizedBox(height: 10),
          Text(
            "Looks like you haven't added anything yet.",
            style: TextStyle(color: Colors.grey[500]),
          ),
          SizedBox(height: 40),
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            style: ElevatedButton.styleFrom(
              backgroundColor: FoodAppColors.tela,
              foregroundColor: Colors.white,
              padding: EdgeInsets.symmetric(horizontal: 40, vertical: 15),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
            ),
            child: Text("Start Shopping", style: TextStyle(fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  Widget _buildFooter() {
    return Container(
      padding: EdgeInsets.all(25),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(35),
          topRight: Radius.circular(35),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 20,
            offset: Offset(0, -10),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Total Price", style: TextStyle(color: Colors.grey[500], fontSize: 13, fontWeight: FontWeight.w500)),
                  SizedBox(height: 4),
                  Text(
                    '\u{20B9}${totalamount.toStringAsFixed(2)}',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900, color: Colors.black87),
                  ),
                ],
              ),
              Container(
                width: 160,
                height: 55,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [FoodAppColors.tela, FoodAppColors.telamoredeep],
                  ),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: FoodAppColors.tela.withOpacity(0.3),
                      blurRadius: 10,
                      offset: Offset(0, 5),
                    ),
                  ],
                ),
                child: ElevatedButton(
                  onPressed: _checkout,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    shadowColor: Colors.transparent,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("Checkout", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)),
                      SizedBox(width: 8),
                      Icon(Icons.arrow_forward_rounded, size: 18, color: Colors.white),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _removeItem(ProductsCart item, int index) {
    dbmanager.deleteProducts(item.id!);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("${item.pname} removed from basket"),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        backgroundColor: Colors.black87,
      ),
    );
    _refreshCart();
  }

  void _updateQuantity(ProductsCart item, int index, int delta) {
    int newQty = (item.quantity ?? 1) + delta;
    if (newQty < 1) return;
    
    setState(() {
      item.quantity = newQty;
      // Update price calculation logic here
      _refreshCart();
    });
    dbmanager.updateStudent(item);
  }

  void _checkout() {
    if (FoodAppConstant.isLogin) {
      Navigator.push(context, MaterialPageRoute(builder: (context) => ShowAddress("0")));
    } else {
      Navigator.push(context, MaterialPageRoute(builder: (context) => SignInPage()));
    }
  }
}
