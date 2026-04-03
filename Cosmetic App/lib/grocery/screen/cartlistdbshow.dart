import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:royalmart/grocery/dbhelper/database_helper.dart';
import 'package:royalmart/grocery/model/cardmodel.dart';
import 'package:royalmart/grocery/General/AppConstant.dart';
import 'package:sqflite/sqflite.dart';

class CartItemShow extends StatefulWidget {
  @override
  _CartItemShowState createState() => _CartItemShowState();
}

class _CartItemShowState extends State<CartItemShow> {
  DatabaseHelper databaseHelper = DatabaseHelper();
  List<Note>? noteList;
  int count = 0;
  @override
  Widget build(BuildContext context) {
    if (noteList == null) {
      noteList = <Note>[];
//      updateListView();
    }
    return ListView.builder(
      itemCount: count,
      itemBuilder: (BuildContext context, int position) {
        return Container(
          margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: GroceryAppColors.tela.withOpacity(0.1),
                spreadRadius: 1,
                blurRadius: 8,
                offset: Offset(0, 2),
              ),
            ],
          ),
          child: InkWell(
            onTap: () {
//                  Navigator.push(
//                    context,
//                    MaterialPageRoute(builder: (context) => ProductDetails()),
//                  );
            },
            borderRadius: BorderRadius.circular(16),
            child: Padding(
              padding: EdgeInsets.all(12),
              child: Row(
                children: <Widget>[
                  // Product Image
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: GroceryAppColors.tela.withOpacity(0.2),
                        width: 1,
                      ),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.network(
                        this.noteList![position].image,
                        fit: BoxFit.cover,
                        height: 100,
                        width: 80,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            height: 100,
                            width: 80,
                            color: GroceryAppColors.tela.withOpacity(0.1),
                            child: Icon(
                              Icons.image_not_supported,
                              color: GroceryAppColors.tela.withOpacity(0.5),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                  SizedBox(width: 16),

                  // Product Details
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: <Widget>[
                        Text(
                          this.noteList![position].title,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: GroceryAppColors.black,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        SizedBox(height: 8),
                        Row(
                          children: <Widget>[
                            Text(
                              '\$200',
                              style: TextStyle(
                                color: GroceryAppColors.tela,
                                fontWeight: FontWeight.bold,
                                fontSize: 18,
                              ),
                            ),
                            SizedBox(width: 8),
                            Text(
                              '(\$400)',
                              style: TextStyle(
                                fontWeight: FontWeight.w500,
                                fontStyle: FontStyle.italic,
                                color: Colors.grey,
                                fontSize: 14,
                                decoration: TextDecoration.lineThrough,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 4),
                        Container(
                          padding:
                              EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                GroceryAppColors.tela.withOpacity(0.15),
                                GroceryAppColors.telamoredeep.withOpacity(0.15),
                              ],
                            ),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            '50% OFF',
                            style: TextStyle(
                              color: GroceryAppColors.telamoredeep,
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

//
//  void updateListView() {
//
//    final Future<Database> dbFuture = databaseHelper.initializeDatabase();
//    dbFuture.then((database) {
//
//      Future<List<Note>> noteListFuture = databaseHelper.getNoteList();
//      noteListFuture.then((noteList) {
//        setState(() {
//          this.noteList = noteList;
//          this.count = noteList.length;
//        });
//      });
//    });
//  }
}
