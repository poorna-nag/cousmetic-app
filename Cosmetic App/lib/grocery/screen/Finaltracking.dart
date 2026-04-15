// import 'dart:convert';

// import 'package:flutter/material.dart';
// import 'package:flutter_rating_bar/flutter_rating_bar.dart';
// import 'package:royalmart/grocery/General/AppConstant.dart';
// import 'package:royalmart/grocery/dbhelper/database_helper.dart';
// import 'package:royalmart/grocery/model/CancleandRefundmodel.dart';
// import 'package:royalmart/grocery/model/InvoiceTrackmodel.dart';
// import 'package:royalmart/grocery/screen/detailpage1.dart';
// import 'package:http/http.dart' as http;
// import 'package:royalmart/grocery/screen/myorder.dart';
// import 'package:shared_preferences/shared_preferences.dart';

// class FinalOrderTracker extends StatelessWidget {
//   String? invoiceno;
//   String? dateval;
//   String? status;
//   int? difference;
//   int? daliverydate;
//   FinalOrderTracker(this.invoiceno, this.dateval, this.status);
//   List<String> list;
//   getSuvstring() {
//     String date = dateval!.substring(0, 10);
//     list = date.split("-");
//     int a = int.parse(list[0]);
//     int b = int.parse(list[1]);
//     int c = int.parse(list[2]);
//     daliverydate = int.parse(list[2]);
//     final birthday = DateTime(a, b, c);
//     final date2 = DateTime.now();

//     difference = date2.difference(birthday).inDays;
//   }

//   @override
//   Widget build(BuildContext context) {
//     getSuvstring();
//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: GroceryAppColors.tela,
//         leading: IconButton(
//             color: Colors.white,
//             icon: Icon(Icons.arrow_back),
//             onPressed: () {
//               Navigator.pop(context);
//             }),
//         title: Text(
//           "My Orders",
//           style: TextStyle(color: Colors.white, fontSize: 20),
//         ),
//       ),
//       body: Column(
//         children: <Widget>[
// //          createHeader(),
// //        createSubTitle(),
//           Expanded(
//               child: FutureBuilder(
//                   future: trackInvoiceOrder(invoiceno!),
//                   builder: (context, snapshot) {
//                     if (snapshot.hasData) {
//                       return ListView.builder(
//                         itemCount: snapshot.data!.length == null
//                             ? 0
//                             : snapshot.data!.length,
//                         shrinkWrap: true,
//                         primary: false,
//                         scrollDirection: Axis.vertical,
//                         itemBuilder: (BuildContext context, int index) {
//                           InvoiceInvoice item = snapshot.data![index];
//                           return Stack(
//                             children: <Widget>[
// //                              Expanded(
// ////              padding: EdgeInsets.only(right: 8, top: 4),
// //                                child: Container(
// //                                  margin: EdgeInsets.only(left: 10,right: 10),
// //                                  child: Text(item.productName==null? 'name':item.productName,
// //                                    maxLines: 2,
// //                                    softWrap: true,
// //                                    style:TextStyle(fontSize: 18, fontWeight: FontWeight.w400, color: Colors.black)
// //                                        .copyWith(fontSize: 14),
// //                                  ),
// //                                ),
// //                              ),

//                               InkWell(
//                                 onTap: () {
//                                   Navigator.push(
//                                     context,
//                                     MaterialPageRoute(
//                                         builder: (context) =>
//                                             ProductDetails1(item.productId!)),
//                                   );
//                                 },
//                                 child: Container(
//                                   margin: EdgeInsets.only(
//                                       left: 10, right: 16, top: 16),
//                                   decoration: BoxDecoration(
//                                       color: Colors.white,
//                                       borderRadius: BorderRadius.all(
//                                           Radius.circular(16))),
//                                   child: Row(
//                                     children: <Widget>[
//                                       Container(
//                                         margin: EdgeInsets.only(
//                                             right: 8,
//                                             left: 0,
//                                             top: 8,
//                                             bottom: 8),
//                                         width: 90,
//                                         height: 100,
//                                         decoration: BoxDecoration(
//                                             border: Border.all(
//                                                 color: GroceryAppColors.tela),
//                                             borderRadius: BorderRadius.all(
//                                                 Radius.circular(14)),
//                                             color: Colors.blue.shade200,
//                                             image: DecorationImage(
//                                                 fit: BoxFit.fill,
//                                                 image: NetworkImage(
//                                                   GroceryAppConstant
//                                                           .Product_Imageurl1 +
//                                                       item.image!,
//                                                 ))),
//                                       ),
//                                       Expanded(
//                                         child: Container(
//                                           padding: const EdgeInsets.all(8.0),
//                                           child: Column(
//                                             mainAxisSize: MainAxisSize.max,
//                                             crossAxisAlignment:
//                                                 CrossAxisAlignment.start,
//                                             children: <Widget>[
//                                               Row(
//                                                 children: <Widget>[
//                                                   Container(
//                                                     child: Expanded(
//                                                       child: Text(
//                                                         item.productName == null
//                                                             ? 'name'
//                                                             : item.productName ??
//                                                                 "",
//                                                         maxLines: 2,
//                                                         softWrap: true,
//                                                         style: TextStyle(
//                                                                 fontSize: 18,
//                                                                 fontWeight:
//                                                                     FontWeight
//                                                                         .w400,
//                                                                 color: Colors
//                                                                     .black)
//                                                             .copyWith(
//                                                                 fontSize: 14),
//                                                       ),
//                                                     ),
//                                                   ),
//                                                 ],
//                                               ),

//                                               SizedBox(height: 6),
//                                               Row(
//                                                 children: <Widget>[
//                                                   item.color != null
//                                                       ? item.color!.length > 0
//                                                           ? Text(
//                                                               'COLOR: ${item.color}',
//                                                               style: TextStyle(
//                                                                       fontWeight:
//                                                                           FontWeight
//                                                                               .w400,
//                                                                       color: Colors
//                                                                           .black)
//                                                                   .copyWith(
//                                                                       color: Colors
//                                                                           .grey,
//                                                                       fontSize:
//                                                                           14),
//                                                             )
//                                                           : Row()
//                                                       : Row(),
//                                                   SizedBox(width: 20),
//                                                 ],
//                                               ),

//                                               item.quantity != null
//                                                   ? Text(
//                                                       'Quantity: ${item.quantity}',
//                                                       style: TextStyle(
//                                                               fontWeight:
//                                                                   FontWeight
//                                                                       .w400,
//                                                               color:
//                                                                   Colors.black)
//                                                           .copyWith(
//                                                               color:
//                                                                   Colors.grey,
//                                                               fontSize: 14),
//                                                     )
//                                                   : Row(),
// //                      SizedBox(height: 3),
//                                               item.size != null
//                                                   ? item.size!.length > 0
//                                                       ? Text(
//                                                           'Size: ${item.size}',
//                                                           style: TextStyle(
//                                                                   fontWeight:
//                                                                       FontWeight
//                                                                           .w400,
//                                                                   color: Colors
//                                                                       .black)
//                                                               .copyWith(
//                                                                   color: Colors
//                                                                       .grey,
//                                                                   fontSize: 14),
//                                                         )
//                                                       : Row()
//                                                   : Row(),
//                                               Container(
//                                                 child: Row(
//                                                   mainAxisAlignment:
//                                                       MainAxisAlignment
//                                                           .spaceBetween,
//                                                   children: <Widget>[
//                                                     Text(
//                                                       item.price == null
//                                                           ? '100'
//                                                           : '\u{20B9} ${calDiscount(item.price ?? "", item.userPer ?? "")}',
//                                                       style: TextStyle(
//                                                         color: Theme.of(context)
//                                                             .accentColor,
//                                                         fontWeight:
//                                                             FontWeight.w700,
//                                                       ).copyWith(
//                                                           color: Colors.green),
//                                                     ),
//                                                     status == "Delivered"
//                                                         ? ElevatedButton(
//                                                             onPressed: () {
//                                                               showDilogueReviw(
//                                                                   context,
//                                                                   item.productId ??
//                                                                       "");
//                                                             },

//                                                             // padding:
//                                                             //     EdgeInsets.only(
//                                                             //         left: 10,
//                                                             //         right: 10),
//                                                             style:
//                                                                 ElevatedButton
//                                                                     .styleFrom(
//                                                               elevation: 0,
//                                                               shape: RoundedRectangleBorder(
//                                                                   borderRadius:
//                                                                       BorderRadius
//                                                                           .circular(
//                                                                               30.0)),
//                                                               textStyle:
//                                                                   TextStyle(
//                                                                 color: Colors
//                                                                     .white,
//                                                               ),
//                                                               padding:
//                                                                   EdgeInsets
//                                                                       .all(0.0),
//                                                             ),
//                                                             child: Text(
//                                                               "Review",
//                                                               style: TextStyle(
//                                                                   color: Colors
//                                                                       .black),
//                                                             ),
//                                                           )
//                                                         : Row(),

//                                                     //Add review Button
//                                                   ],
//                                                 ),
//                                               ),
//                                             ],
//                                           ),
//                                         ),
//                                         flex: 100,
//                                       )
//                                     ],
//                                   ),
//                                 ),
//                               ),
//                             ],
//                           );
//                         },
//                       );
//                     } else {
//                       return Center(child: CircularProgressIndicator());
//                     }
//                   })),
//           footer(context),
//         ],
//       ),
//     );
//   }

//   footer(BuildContext context) {
//     return Container(
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.center,
//         mainAxisAlignment: MainAxisAlignment.end,
//         children: <Widget>[
//           Row(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: <Widget>[
//               daliverydate == 00
//                   ? ((status != 'Cancelled')
//                       ? ElevatedButton(
//                           onPressed: () {
//                             showDilogue(context);
//                             val = "can";
//                           },
//                           style: ElevatedButton.styleFrom(
//                             elevation: 0,
//                             shape: RoundedRectangleBorder(
//                                 borderRadius: BorderRadius.circular(30.0)),
//                             textStyle: TextStyle(
//                               color: Colors.white,
//                             ),
//                             padding: EdgeInsets.all(0.0),
//                           ),
//                           child: Text(
//                             "Cancel",
//                           ),
//                         )
//                       : Row())
//                   : Row(),
//               SizedBox(
//                 width: 15.0,
//               ),
//               daliverydate != 00
//                   ? ElevatedButton(
//                       onPressed: () {
//                         showDilogue(context);
//                         val = "rep";
//                       },
//                       style: ElevatedButton.styleFrom(
//                         elevation: 0,
//                         shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(30.0)),
//                         textStyle: TextStyle(
//                           color: Colors.white,
//                         ),
//                         padding: EdgeInsets.all(0.0),
//                       ),
//                       child: Text(
//                         "Return",
//                         style: TextStyle(color: Colors.white),
//                       ),
//                     )
//                   : Row(),
//             ],
//           ),
//           SizedBox(height: 8),
// //          RaisedButton(
// //            onPressed: () {
// //
// //
// //            },
// //            color: Colors.amberAccent,
// //            padding: EdgeInsets.only(top: 12, left: 60, right: 60, bottom: 12),
// //            shape: RoundedRectangleBorder(
// //                borderRadius: BorderRadius.all(Radius.circular(24))),
// //            child: Text(
// //              "Buy Now",
// //
// //            ),
// //          ),
//           SizedBox(height: 8),
//         ],
//       ),
//       margin: EdgeInsets.only(top: 16),
//     );
//   }

//   createHeader() {
//     return Container(
//       alignment: Alignment.topLeft,
//       child: Text(
//         "SHOPPING CART",
//       ),
//       margin: EdgeInsets.only(left: 12, top: 12),
//     );
//   }

//   String calDiscount(String byprice, String discount2) {
//     String returnStr;
//     double discount = 0.0;
//     returnStr = discount.toString();
//     double byprice1 = double.parse(byprice);
//     double discount1 = double.parse(discount2);

//     discount = (byprice1 - (byprice1 * discount1) / 100.0);

//     returnStr = discount.toStringAsFixed(2);
//     print(returnStr);
//     return returnStr;
//   }

//   var _formKey12 = GlobalKey<FormState>();
//   String val = "";
//   final resignofcause = TextEditingController();
//   final resignofcause1 = TextEditingController();
//   double _ratingController;

//   showDilogue(BuildContext context) {
//     Dialog errorDialog = Dialog(
//       shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(12.0)), //this right here
//       child: Container(
//         height: 250.0,
//         width: 300.0,
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: <Widget>[
//             Form(
//               key: _formKey12,
//               child: Padding(
//                   padding: EdgeInsets.all(10.0),
//                   child: TextFormField(
//                       maxLines: 4,
// //                    keyboardType: TextInputType.number, // Use mobile input type for emails.
//                       controller: resignofcause,
//                       validator: (String? value) {
//                         print("Length${value!.length}");
//                         if (value.isEmpty && value.length > 10) {
//                           return " Please enter the  reason";
//                         }
//                       },
//                       decoration: new InputDecoration(
//                         hintText: 'Reason',
//                         labelText: 'Please mention reason',
//                         focusedBorder: OutlineInputBorder(
//                           borderSide:
//                               BorderSide(color: Colors.black54, width: 3.0),
//                         ),

// //                                      icon: new Icon(Icons.queue_play_next),
//                         enabledBorder: OutlineInputBorder(
//                           borderSide:
//                               BorderSide(color: Colors.black54, width: 3.0),
//                         ),
//                       ))),
//             ),
//             TextButton(
//                 onPressed: () {
//                   cancleandRefund(val, context);
//                   Navigator.of(context).pop();
//                 },
//                 child: Text(
//                   'Submit !',
//                   style:
//                       TextStyle(color: GroceryAppColors.pink, fontSize: 18.0),
//                 ))
//           ],
//         ),
//       ),
//     );
//     showDialog(
//         context: context, builder: (BuildContext context) => errorDialog);
//   }

//   cancleandRefund(String val, BuildContext context) async {
//     SharedPreferences pref = await SharedPreferences.getInstance();
//     String? mobile = pref.getString("mobile");

//     String link = GroceryAppConstant.base_url + "api/order_status.php";
//     var map = new Map<String, dynamic>();
//     map['user_id'] = mobile;
//     map['order_id'] = invoiceno;
//     map['status'] = val;
//     map['note'] = resignofcause.text;
//     map['api_id'] = GroceryAppConstant.Shop_id;
//     final response = await http.post(Uri.parse(link), body: map);
//     if (response.statusCode == 200) {
//       var responseData = json.decode(response.body);
//       print(responseData.toString());
//       CancleandRefund user =
//           CancleandRefund.fromJson(jsonDecode(response.body));
//       Navigator.push(
//         context,
//         MaterialPageRoute(builder: (context) => TrackOrder()),
//       );

//       showLongToast(user.message);
//     }
//   }

//   senReview(BuildContext context, String id) async {
//     String link = GroceryAppConstant.base_url + "manage/api/reviews/add";

//     print(GroceryAppConstant.user_id);
//     print(GroceryAppConstant.API_KEY);
//     print(_ratingController.toString());
//     print(resignofcause1.text);
//     print(id);
//     var map = new Map<String, dynamic>();
//     map['user_id'] = GroceryAppConstant.user_id;
//     map['X-Api-Key'] = GroceryAppConstant.API_KEY;
//     map['stars'] =
//         (_ratingController.toStringAsFixed(GroceryAppConstant.val)).toString();
//     map['review'] = resignofcause1.text;
//     map['shop_id'] = GroceryAppConstant.Shop_id;
//     map['product'] = id;
//     map['dates'] = " ";
//     final response = await http.post(Uri.parse(link), body: map);
//     if (response.statusCode == 200) {
//       var responseData = json.decode(response.body);
//       print(responseData.toString());
//       CancleandRefund1 user =
//           CancleandRefund1.fromJson(jsonDecode(response.body));
// //        Navigator.push(
// //          context,
// //          MaterialPageRoute(builder: (context) => TrackOrder()),);

// //        showLongToast("Rivew submitted successfully");
//       showLongToast(user.message);
//     } else {
//       throw Exception("Nothing is generated");
//     }
//   }

//   showDilogueReviw(BuildContext context, String id) {
//     Dialog errorDialog = Dialog(
//       shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(12.0)), //this right here
//       child: Container(
//         height: 250.0,
//         width: 300.0,
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: <Widget>[
//             Form(
//               key: _formKey12,
//               child: Padding(
//                   padding: EdgeInsets.all(10.0),
//                   child: TextFormField(
//                       maxLines: 4,
// //                      keyboardType: TextInputType.number, // Use mobile input type for emails.
//                       controller: resignofcause1,
//                       validator: (String? value) {
//                         print("Length${value!.length}");
//                         if (value.isEmpty && value.length > 10) {
//                           return " Please enter the  review";
//                         }
//                       },
//                       decoration: new InputDecoration(
//                         hintText: 'Review',
//                         labelText: 'Please mention review',
//                         focusedBorder: OutlineInputBorder(
//                           borderSide:
//                               BorderSide(color: Colors.black54, width: 3.0),
//                         ),

// //                                      icon: new Icon(Icons.queue_play_next),
//                         enabledBorder: OutlineInputBorder(
//                           borderSide:
//                               BorderSide(color: Colors.black54, width: 3.0),
//                         ),
//                       ))),
//             ),
//             RatingBar.builder(
//               initialRating: 1,
//               minRating: 1,
//               direction: Axis.horizontal,
//               allowHalfRating: true,
//               itemCount: 5,
//               itemPadding: EdgeInsets.symmetric(horizontal: 4.0),
//               itemBuilder: (context, _) => Icon(
//                 Icons.star,
//                 color: Colors.amber,
//               ),
//               onRatingUpdate: (rating) {
//                 _ratingController = rating;
//                 print(_ratingController);
//               },
//             ),
//             TextButton(
//                 onPressed: () {
//                   senReview(context, id);
//                   Navigator.of(context).pop();
//                 },
//                 child: Text(
//                   'Submit !',
//                   style:
//                       TextStyle(color: GroceryAppColors.pink, fontSize: 18.0),
//                 ))
//           ],
//         ),
//       ),
//     );
//     showDialog(
//         context: context, builder: (BuildContext context) => errorDialog);
//   }
// }

// //  createSubTitle() {
// //    return Container(
// //      alignment: Alignment.topLeft,
// //      child: Text(
// //        'Total (${Constant.itemcount}) Items',
// //        style: CustomTextStyle.textFormFieldBold
// //            .copyWith(fontSize: 12, color: Colors.grey),
// //      ),
// //      margin: EdgeInsets.only(left: 12, top: 4),
// //    );
// //  }
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:royalmart/grocery/General/AppConstant.dart';
import 'package:royalmart/grocery/dbhelper/database_helper.dart';
import 'package:royalmart/grocery/model/CancleandRefundmodel.dart';
import 'package:royalmart/grocery/model/InvoiceTrackmodel.dart';
import 'package:royalmart/grocery/screen/detailpage.dart';
import 'package:http/http.dart' as http;
import 'package:royalmart/grocery/screen/detailpage1.dart';
import 'package:royalmart/grocery/screen/myorder.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FinalOrderTracker extends StatelessWidget {
  final String? invoiceno;
  final String? dateval;
  final String? status;
  int? difference;
  int? daliverydate;
  FinalOrderTracker(this.invoiceno, this.dateval, this.status);
  List<String>? list;
  getSuvstring() {
    String date = dateval!.substring(0, 10);
    list = date.split("-");
    int a = int.parse(list![0]);
    int b = int.parse(list![1]);
    int c = int.parse(list![2]);
    daliverydate = int.parse(list![2]);
    final birthday = DateTime(a, b, c);
    final date2 = DateTime.now();

    difference = date2.difference(birthday).inDays;
  }

  @override
  Widget build(BuildContext context) {
    getSuvstring();
    return Scaffold(
      backgroundColor: Color(0xFFFCE4EC),
      appBar: AppBar(
        elevation: 0,
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [const Color.fromARGB(255, 247, 48, 107), const Color.fromARGB(255, 239, 42, 104)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        leading: IconButton(
            color: Colors.white,
            icon: Icon(Icons.arrow_back),
            onPressed: () {
              Navigator.pop(context);
            }),
        title: Text(
          "My Orders",
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFFFCE4EC).withOpacity(0.3),
              Colors.white,
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Column(
          children: <Widget>[
            Expanded(
                child: FutureBuilder(
                    future: trackInvoiceOrder(invoiceno ?? ""),
                    builder: (context, snapshot) {
                      if (snapshot.hasData) {
                        return ListView.builder(
                          padding: EdgeInsets.all(16),
                          itemCount: snapshot.data?.length ?? 0,
                          itemBuilder: (BuildContext context, int index) {
                            InvoiceInvoice item = snapshot.data![index];
                            return Container(
                              margin: EdgeInsets.only(bottom: 16),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(20),
                                boxShadow: [
                                  BoxShadow(
                                    color:
                                        GroceryAppColors.tela.withOpacity(0.12),
                                    blurRadius: 20,
                                    offset: Offset(0, 8),
                                  ),
                                ],
                              ),
                              child: Material(
                                color: Colors.transparent,
                                child: InkWell(
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) => ProductDetails1(
                                              item.productId ?? "")),
                                    );
                                  },
                                  borderRadius: BorderRadius.circular(20),
                                  child: Padding(
                                    padding: EdgeInsets.all(16),
                                    child: Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        // Product Image
                                        Container(
                                          width: 100,
                                          height: 100,
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(16),
                                            gradient: LinearGradient(
                                              colors: [
                                                GroceryAppColors.tela
                                                    .withOpacity(0.08),
                                                Color(0xFFFCE4EC)
                                                    .withOpacity(0.5),
                                              ],
                                            ),
                                          ),
                                          child: ClipRRect(
                                            borderRadius:
                                                BorderRadius.circular(16),
                                            child: Image.network(
                                              GroceryAppConstant
                                                      .Product_Imageurl1 +
                                                  item.image.toString(),
                                              fit: BoxFit.cover,
                                              errorBuilder:
                                                  (context, error, stackTrace) {
                                                return Container(
                                                  decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            16),
                                                    color: Color(0xFFFCE4EC),
                                                  ),
                                                  child: Icon(
                                                    Icons
                                                        .image_not_supported_outlined,
                                                    color:
                                                        GroceryAppColors.tela,
                                                    size: 40,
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
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              // Product Name
                                              Text(
                                                item.productName ?? 'Product',
                                                maxLines: 2,
                                                overflow: TextOverflow.ellipsis,
                                                style: TextStyle(
                                                  fontSize: 15,
                                                  fontWeight: FontWeight.w600,
                                                  color: Color(0xFF2E2E2E),
                                                  height: 1.3,
                                                ),
                                              ),

                                              SizedBox(height: 8),

                                              // Attributes Row
                                              Wrap(
                                                spacing: 6,
                                                runSpacing: 6,
                                                children: [
                                                  if (item.color != null &&
                                                      item.color!.isNotEmpty)
                                                    _buildAttribute(
                                                        'Color', item.color!),
                                                  if (item.size != null &&
                                                      item.size!.isNotEmpty)
                                                    _buildAttribute(
                                                        'Size', item.size!),
                                                  if (item.quantity != null)
                                                    _buildAttribute(
                                                        'Qty',
                                                        item.quantity
                                                            .toString()),
                                                ],
                                              ),

                                              SizedBox(height: 12),

                                              // Price & Review Button
                                              Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.end,
                                                children: [
                                                  // Price
                                                  Container(
                                                    padding:
                                                        EdgeInsets.symmetric(
                                                      horizontal: 12,
                                                      vertical: 8,
                                                    ),
                                                    decoration: BoxDecoration(
                                                      gradient: LinearGradient(
                                                        colors: [
                                                          const Color.fromARGB(255, 249, 57, 102),
                                                          const Color.fromARGB(255, 255, 55, 95),
                                                        ],
                                                      ),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              12),
                                                      boxShadow: [
                                                        BoxShadow(
                                                          color:
                                                              GroceryAppColors
                                                                  .tela
                                                                  .withOpacity(
                                                                      0.3),
                                                          blurRadius: 8,
                                                          offset: Offset(0, 4),
                                                        ),
                                                      ],
                                                    ),
                                                    child: Text(
                                                      '\u{20B9}${calDiscount(item.price ?? "0", item.userPer ?? "0")}',
                                                      style: TextStyle(
                                                        color: Colors.white,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        fontSize: 16,
                                                      ),
                                                    ),
                                                  ),

                                                  // Review Button
                                                  if (status == "Delivered")
                                                    InkWell(
                                                      onTap: () {
                                                        showDilogueReviw(
                                                            context,
                                                            item.productId ??
                                                                "");
                                                      },
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              10),
                                                      child: Container(
                                                        padding: EdgeInsets
                                                            .symmetric(
                                                          horizontal: 12,
                                                          vertical: 8,
                                                        ),
                                                        decoration:
                                                            BoxDecoration(
                                                          border: Border.all(
                                                            color:
                                                                GroceryAppColors
                                                                    .tela,
                                                            width: 1.5,
                                                          ),
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(10),
                                                        ),
                                                        child: Row(
                                                          mainAxisSize:
                                                              MainAxisSize.min,
                                                          children: [
                                                            Icon(
                                                              Icons
                                                                  .star_outline_rounded,
                                                              size: 16,
                                                              color:
                                                                  GroceryAppColors
                                                                      .tela,
                                                            ),
                                                            SizedBox(width: 4),
                                                            Text(
                                                              "Review",
                                                              style: TextStyle(
                                                                color:
                                                                    GroceryAppColors
                                                                        .tela,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w600,
                                                                fontSize: 13,
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                    ),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            );
                          },
                        );
                      } else {
                        return Center(
                          child: Container(
                            padding: EdgeInsets.all(20),
                            decoration: BoxDecoration(
                              color: GroceryAppColors.tela.withOpacity(0.1),
                              shape: BoxShape.circle,
                            ),
                            child: CircularProgressIndicator(
                              valueColor: AlwaysStoppedAnimation<Color>(
                                GroceryAppColors.tela,
                              ),
                              strokeWidth: 3,
                            ),
                          ),
                        );
                      }
                    })),
            footer(context),
          ],
        ),
      ),
    );
  }

  footer(BuildContext context) {
    return Container(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.end,
        children: <Widget>[
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              daliverydate == 00
                  ? ((status != 'Cancelled')
                      ? ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Color(0xFFE91E63),
                            foregroundColor: Colors.white,
                            padding: EdgeInsets.symmetric(
                                horizontal: 60, vertical: 14),
                            shape: RoundedRectangleBorder(
                                borderRadius:
                                    BorderRadius.all(Radius.circular(12))),
                            elevation: 3,
                          ),
                          onPressed: () {
                            val = "can";
                            showDilogue(context);
                          },
                          child: Text(
                            "Cancel",
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 15,
                            ),
                          ),
                        )
                      : Row())
                  : Row(),
              SizedBox(
                width: 15.0,
              ),
              daliverydate != 00
                  ? ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: GroceryAppColors.telamoredeep,
                        foregroundColor: Colors.white,
                        padding:
                            EdgeInsets.symmetric(horizontal: 60, vertical: 14),
                        shape: RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius.all(Radius.circular(12))),
                        elevation: 3,
                      ),
                      onPressed: () {
                        val = "rep";
                        showDilogue(context);
                      },
                      child: Text(
                        "Return",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                          fontSize: 15,
                        ),
                      ),
                    )
                  : Row(),
            ],
          ),
          SizedBox(height: 8),
//          RaisedButton(
//            onPressed: () {
//
//
//            },
//            color: Colors.amberAccent,
//            padding: EdgeInsets.only(top: 12, left: 60, right: 60, bottom: 12),
//            shape: RoundedRectangleBorder(
//                borderRadius: BorderRadius.all(Radius.circular(24))),
//            child: Text(
//              "Buy Now",
//
//            ),
//          ),
          SizedBox(height: 8),
        ],
      ),
      margin: EdgeInsets.only(top: 16),
    );
  }

  Widget _buildAttribute(String label, String value) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: GroceryAppColors.tela.withOpacity(0.08),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: GroceryAppColors.tela.withOpacity(0.2),
          width: 1,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            '$label: ',
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w500,
              color: Colors.grey[600],
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: GroceryAppColors.telamoredeep,
            ),
          ),
        ],
      ),
    );
  }

  createHeader() {
    return Container(
      alignment: Alignment.topLeft,
      child: Text(
        "SHOPPING CART",
      ),
      margin: EdgeInsets.only(left: 12, top: 12),
    );
  }

  String calDiscount(String byprice, String discount2) {
    String returnStr;
    double discount = 0.0;
    returnStr = discount.toString();
    double byprice1 = double.parse(byprice);
    double discount1 = double.parse(discount2);

    discount = (byprice1 - (byprice1 * discount1) / 100.0);

    returnStr = discount.toStringAsFixed(2);
    print(returnStr);
    return returnStr;
  }

  var _formKey12 = GlobalKey<FormState>();
  String val = "";
  final resignofcause = TextEditingController();
  final resignofcause1 = TextEditingController();
  double? _ratingController;

  showDilogue(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24.0)),
          child: Container(
            padding: EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Text(
                  val == "can" ? "Cancel Order" : "Return Order",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: GroceryAppColors.black,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  "Please provide a reason for this request",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.grey[600],
                    fontSize: 14,
                  ),
                ),
                SizedBox(height: 24),
                Form(
                  key: _formKey12,
                  child: TextFormField(
                    maxLines: 3,
                    controller: resignofcause,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return "Please enter a reason";
                      }
                      if (value.trim().length < 5) {
                        return "Reason is too short";
                      }
                      return null;
                    },
                    decoration: InputDecoration(
                      hintText: 'Enter your reason here...',
                      filled: true,
                      fillColor: Colors.grey[50],
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide(color: Color(0xFFE91E63), width: 1.5),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide(color: Colors.grey[200]!, width: 1.5),
                      ),
                      errorBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide(color: Colors.red[300]!, width: 1.5),
                      ),
                      focusedErrorBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide(color: Colors.red, width: 1.5),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 24),
                Row(
                  children: [
                    Expanded(
                      child: TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: Text(
                          "Dismiss",
                          style: TextStyle(color: Colors.grey[600], fontWeight: FontWeight.w600),
                        ),
                      ),
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [Color(0xFFE91E63), Color(0xFFF06292)],
                          ),
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                              color: Color(0xFFE91E63).withOpacity(0.3),
                              blurRadius: 8,
                              offset: Offset(0, 4),
                            ),
                          ],
                        ),
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.transparent,
                            shadowColor: Colors.transparent,
                            padding: EdgeInsets.symmetric(vertical: 12),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          ),
                          onPressed: () {
                            if (_formKey12.currentState!.validate()) {
                              cancleandRefund(val, context);
                              Navigator.of(context).pop();
                            }
                          },
                          child: Text(
                            "Submit",
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  cancleandRefund(String val, BuildContext context) async {
    SharedPreferences pref = await SharedPreferences.getInstance();
    String? mobile = pref.getString("mobile");

    String link = GroceryAppConstant.base_url + "api/order_status.php";
    var map = new Map<String, dynamic>();
    map['user_id'] = mobile;
    map['order_id'] = invoiceno;
    map['status'] = val;
    map['note'] = resignofcause.text;
    map['api_id'] = GroceryAppConstant.Shop_id;
    
    try {
      final response = await http.post(Uri.parse(link), body: map);
      if (response.statusCode == 200) {
        var responseData = json.decode(response.body);
        print("Cancel Response: $responseData");
        
        CancleandRefund user = CancleandRefund.fromJson(responseData);
        
        showLongToast(user.message ?? "Request submitted successfully");
        
        // Return to order list and refresh
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (context) => TrackOrder()),
          (route) => route.isFirst,
        );
      } else {
        showLongToast("Server returned error: ${response.statusCode}");
      }
    } catch (e) {
      showLongToast("Error: $e");
    }
  }

  senReview(BuildContext context, String id) async {
    String link = GroceryAppConstant.base_url + "manage/api/reviews/add";

    print(GroceryAppConstant.user_id);
    print(GroceryAppConstant.API_KEY);
    print(_ratingController.toString());
    print(resignofcause1.text);
    print(id);
    var map = new Map<String, dynamic>();
    map['user_id'] = GroceryAppConstant.user_id;
    map['X-Api-Key'] = GroceryAppConstant.API_KEY;
    map['stars'] =
        (_ratingController?.toStringAsFixed(0) ?? "1");
    map['review'] = resignofcause1.text;
    map['shop_id'] = GroceryAppConstant.Shop_id;
    map['product'] = id;
    map['dates'] = " ";
    final response = await http.post(Uri.parse(link), body: map);
    if (response.statusCode == 200) {
      var responseData = json.decode(response.body);
      print(responseData.toString());
      CancleandRefund1 user =
          CancleandRefund1.fromJson(jsonDecode(response.body));
//        Navigator.push(
//          context,
//          MaterialPageRoute(builder: (context) => TrackOrder()),);

//        showLongToast("Rivew submitted successfully");
      showLongToast(user.message ?? "");
    } else {
      throw Exception("Nothing is generated");
    }
  }

  showDilogueReviw(BuildContext context, String id) {
    Dialog errorDialog = Dialog(
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.0)), //this right here
      child: Container(
        height: 250.0,
        width: 300.0,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Form(
              key: _formKey12,
              child: Padding(
                  padding: EdgeInsets.all(10.0),
                  child: TextFormField(
                      maxLines: 4,
//                      keyboardType: TextInputType.number, // Use mobile input type for emails.
                      controller: resignofcause1,
                      validator: (String? value) {
                        // print("Length${value.length}");
                        if (value == null ||
                            value.isEmpty && value.length > 10) {
                          return " Please enter the  review";
                        }
                      },
                      decoration: new InputDecoration(
                        hintText: 'Review',
                        labelText: 'Please mention review',
                        focusedBorder: OutlineInputBorder(
                          borderSide:
                              BorderSide(color: Colors.black54, width: 3.0),
                        ),

//                                      icon: new Icon(Icons.queue_play_next),
                        enabledBorder: OutlineInputBorder(
                          borderSide:
                              BorderSide(color: Colors.black54, width: 3.0),
                        ),
                      ))),
            ),
            RatingBar.builder(
              initialRating: 1,
              minRating: 1,
              direction: Axis.horizontal,
              allowHalfRating: true,
              itemCount: 5,
              itemPadding: EdgeInsets.symmetric(horizontal: 4.0),
              itemBuilder: (context, _) => Icon(
                Icons.star,
                color: Colors.amber,
              ),
              onRatingUpdate: (rating) {
                _ratingController = rating;
                print(_ratingController);
              },
            ),
            TextButton(
                onPressed: () {
                  senReview(context, id);
                  Navigator.of(context).pop();
                },
                child: Text(
                  'Submit !',
                  style:
                      TextStyle(color: GroceryAppColors.pink, fontSize: 18.0),
                ))
          ],
        ),
      ),
    );
    showDialog(
        context: context, builder: (BuildContext context) => errorDialog);
  }
}

//  createSubTitle() {
//    return Container(
//      alignment: Alignment.topLeft,
//      child: Text(
//        'Total (${Constant.itemcount}) Items',
//        style: CustomTextStyle.textFormFieldBold
//            .copyWith(fontSize: 12, color: Colors.grey),
//      ),
//      margin: EdgeInsets.only(left: 12, top: 4),
//    );
//  }
