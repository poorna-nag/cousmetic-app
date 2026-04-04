import 'package:flutter/material.dart';
import 'package:royalmart/grocery/General/AppConstant.dart';
import 'package:royalmart/grocery/StyleDecoration/styleDecoration.dart';
import 'package:royalmart/grocery/dbhelper/wishlistdart.dart';
import 'package:royalmart/grocery/screen/detailpage1.dart';
import 'package:shared_preferences/shared_preferences.dart';

class NewWishList extends StatefulWidget {
  const NewWishList({Key? key}) : super(key: key);

  @override
  State<NewWishList> createState() => _NewWishListState();
}

class _NewWishListState extends State<NewWishList> {
  final DbProductManager1 dbmanager = DbProductManager1();
  List<WishlistsCart>? prodctlist1;
  bool islogin = false;

  void gatinfo() async {
    final pref = await SharedPreferences.getInstance();
    islogin = pref.getBool("isLogin") ?? false;
    if (!mounted) return;
    setState(() {
      GroceryAppConstant.isLogin = islogin;
    });
  }

  void _loadWishlist() async {
    final items = await dbmanager.getProductList3();
    if (!mounted) return;

    setState(() {
      prodctlist1 = items;
      GroceryAppConstant.wishlist = items.length;
    });
  }

  @override
  void initState() {
    super.initState();
    gatinfo();
    _loadWishlist();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: GroceryAppColors.tela1,
      appBar: AppBar(
        backgroundColor: GroceryAppColors.tela,
        leading: IconButton(
          color: Colors.white,
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Wishlist",
          style: TextStyle(color: Colors.white, fontSize: 24),
        ),
      ),
      body: prodctlist1 == null
          ? const Center(child: CircularProgressIndicator())
          : prodctlist1!.isEmpty
              ? const Center(
                  child: Text(
                    "Your wishlist is empty",
                    style: TextStyle(fontSize: 16),
                  ),
                )
              : ListView.builder(
                  itemCount: prodctlist1!.length,
                  itemBuilder: (BuildContext context, int index) {
                    final item = prodctlist1![index];

                    return Dismissible(
                      key: Key(item.id?.toString() ?? '$index'),
                      onDismissed: (direction) {
                        dbmanager.deleteProducts(item.id!);
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("Product removed from wishlist"),
                            duration: Duration(seconds: 1),
                          ),
                        );

                        setState(() {
                          prodctlist1!.removeAt(index);
                          GroceryAppConstant.wishlist =
                              GroceryAppConstant.wishlist > 0
                                  ? GroceryAppConstant.wishlist - 1
                                  : 0;
                        });
                      },
                      background: Container(
                        color: Colors.red,
                        padding: const EdgeInsets.all(5.0),
                        child: const Row(
                          children: <Widget>[
                            Padding(
                              padding: EdgeInsets.only(left: 20.0),
                              child: Icon(Icons.delete, color: Colors.white),
                            ),
                          ],
                        ),
                      ),
                      secondaryBackground: Container(
                        color: Colors.red,
                        padding: const EdgeInsets.all(5.0),
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: <Widget>[
                            Padding(
                              padding: EdgeInsets.only(right: 20.0),
                              child: Icon(Icons.delete, color: Colors.white),
                            ),
                          ],
                        ),
                      ),
                      child: InkWell(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  ProductDetails1(item.pid ?? ""),
                            ),
                          );
                        },
                        child: Container(
                          margin: const EdgeInsets.only(
                              left: 16, right: 16, top: 16),
                          decoration: const BoxDecoration(
                            color: Colors.white,
                            borderRadius:
                                BorderRadius.all(Radius.circular(16)),
                          ),
                          child: Row(
                            children: <Widget>[
                              Container(
                                margin: const EdgeInsets.all(8),
                                width: 110,
                                height: 160,
                                decoration: BoxDecoration(
                                  borderRadius:
                                      const BorderRadius.all(Radius.circular(14)),
                                  color: Colors.blue.shade200,
                                  image: item.pimage == null
                                      ? null
                                      : DecorationImage(
                                          fit: BoxFit.cover,
                                          image: NetworkImage(
                                            GroceryAppConstant.Product_Imageurl +
                                                item.pimage!,
                                          ),
                                        ),
                                ),
                                child: item.pimage == null
                                    ? const Icon(Icons.image_outlined)
                                    : null,
                              ),
                              Expanded(
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: <Widget>[
                                      Text(
                                        item.pname ?? 'name',
                                        maxLines: 2,
                                        softWrap: true,
                                        style: const TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w400,
                                          color: Colors.black,
                                        ),
                                      ),
                                      const SizedBox(height: 6),
                                      Text(
                                        'COLOR ${item.pcolor ?? "-"}',
                                        style: const TextStyle(
                                          color: Colors.grey,
                                          fontSize: 14,
                                        ),
                                      ),
                                      const SizedBox(height: 6),
                                      Text(
                                        'Size ${item.psize ?? "-"}',
                                        style: const TextStyle(
                                          color: Colors.grey,
                                          fontSize: 14,
                                        ),
                                      ),
                                      const SizedBox(height: 8),
                                      Text(
                                        '\u{20B9} ${(double.tryParse(item.pprice ?? "") ?? 0).toStringAsFixed(2)}',
                                        style: const TextStyle(
                                          color: Colors.green,
                                          fontWeight: FontWeight.w700,
                                        ),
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
                  },
                ),
    );
  }
}
