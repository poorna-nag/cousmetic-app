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
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        title: Text(
          "My Cart",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        iconTheme: IconThemeData(color: Colors.black),
      ),
      body: SafeArea(
        child: Column(
          children: <Widget>[
            Expanded(
              child: prodctlist1 == null || prodctlist1!.isEmpty
                  ? _buildEmptyState()
                  : ListView.builder(
                      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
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


  Widget _buildCartItem(ProductsCart item, int index) {
    return Container(
      margin: EdgeInsets.only(bottom: 12),
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        children: [
          // Product Image
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Container(
              width: 80,
              height: 80,
              color: Colors.grey.shade100,
              child: item.pimage != null
                  ? Image.network(
                      FoodAppConstant.Product_Imageurl + item.pimage!,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) => 
                          Icon(Icons.image, color: Colors.grey),
                    )
                  : Icon(Icons.image, color: Colors.grey),
            ),
          ),
          SizedBox(width: 16),
          // Product Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.pname ?? "Product Name",
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 4),
                if (item.psize != null && item.psize!.isNotEmpty)
                  Text(
                    "Size: ${item.psize}",
                    style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                  ),
                SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '\u{20B9}${double.parse(item.pprice ?? "0").toStringAsFixed(2)}',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                    _buildQuantityController(item, index),
                  ],
                ),
              ],
            ),
          ),
          SizedBox(width: 8),
          IconButton(
            icon: Icon(Icons.delete_outline, color: Colors.red[400], size: 22),
            onPressed: () => _removeItem(item, index),
          ),
        ],
      ),
    );
  }

  Widget _buildQuantityController(ProductsCart item, int index) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _buildQtyBtn(Icons.remove, () => _updateQuantity(item, index, -1)),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Text(
            '${item.quantity ?? 1}',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
          ),
        ),
        _buildQtyBtn(Icons.add, () => _updateQuantity(item, index, 1)),
      ],
    );
  }

  Widget _buildQtyBtn(IconData icon, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: Colors.grey.shade100,
          borderRadius: BorderRadius.circular(6),
          border: Border.all(color: Colors.grey.shade300),
        ),
        child: Icon(
          icon,
          size: 18,
          color: Colors.black,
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
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: Offset(0, -5),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Total", style: TextStyle(color: Colors.grey[600], fontSize: 13)),
                Text(
                  '\u{20B9}${totalamount.toStringAsFixed(2)}',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
          SizedBox(
            width: 180,
            height: 50,
            child: ElevatedButton(
              onPressed: _checkout,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                elevation: 0,
              ),
              child: Text("Checkout", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            ),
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
    int oldQty = item.pQuantity ?? 1;
    int newQty = oldQty + delta;
    if (newQty < 1) return;
    
    // Get unit price from currently stored total price / current quantity
    double currentTotalPrice = double.parse(item.pprice ?? "0");
    double unitPrice = currentTotalPrice / oldQty;
    double newTotalPrice = unitPrice * newQty;

    setState(() {
      item.quantity = newQty;
      item.pprice = newTotalPrice.toString();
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
