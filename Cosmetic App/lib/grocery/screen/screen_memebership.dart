import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:royalmart/grocery/General/AppConstant.dart';
import 'package:royalmart/grocery/screen/active_membership.dart';

import 'package:shared_preferences/shared_preferences.dart';

class MembershipList extends StatefulWidget {
  final bool appbarbool;
  const MembershipList(this.appbarbool) : super();
  @override
  _MembershipListState createState() => _MembershipListState();
}

class _MembershipListState extends State<MembershipList> {
  // List<UserAddress> memberships = new List<UserAddress>();
  String? name = "";
  String? joinBonus = "";
  String? joinFee = "";
  String? validity = "";
  String? djoingiTargert = "";
  String? djoingiBonus = "";
  String? discription = "";
  String? prime = "";
  String? mId = "";

  @override
  void initState() {
    getData();
    super.initState();
  }

  getData() async {
    SharedPreferences pref = await SharedPreferences.getInstance();
    setState(() {
      name = pref.getString("mname");
      joinBonus = pref.getString("mBonus");
      joinFee = pref.getString("mJfee");
      discription = pref.getString("mDiscription");
      validity = pref.getString("mvalidity");
      djoingiBonus = pref.getString("mDjoinAmount");
      djoingiTargert = pref.getString("mDjoin");
      prime = pref.getString("prime");
      mId = pref.getString("mID");
    });
    log(name ?? "");
    log(joinBonus ?? "");
    log(discription ?? "");
    log(joinFee ?? "");
    log(validity ?? "");
    log(djoingiTargert ?? "");
    log(djoingiBonus ?? "");
    log(prime ?? "");
    log(mId ?? "");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        extendBodyBehindAppBar: true,
        backgroundColor: GroceryAppColors.tela.withOpacity(0.05),
        appBar: widget.appbarbool == true
            ? AppBar(
                backgroundColor: Colors.transparent,
                elevation: 0,
                flexibleSpace: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [const Color.fromARGB(255, 224, 49, 113), const Color.fromARGB(255, 206, 67, 121)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                ),
                actions: <Widget>[
                  Container(
                    margin: const EdgeInsets.all(12.0),
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) =>
                                  ActiveMembership(mId ?? "", true)),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: GroceryAppColors.telamoredeep,
                        elevation: 4,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(25.0)),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 8),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            prime == "Active" ? Icons.upgrade : Icons.add,
                            size: 16,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            prime == "Active" ? "Upgrade" : "ADD",
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
                leading: IconButton(
                    icon: const Icon(
                      Icons.arrow_back,
                      color: Colors.white,
                    ),
                    onPressed: () {
                      Navigator.pop(context);
                    }),
                title: const Text(
                  "My Membership",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              )
            : null,
        body: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [GroceryAppColors.tela.withOpacity(0.05), Colors.white],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Modern Header
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [const Color.fromARGB(255, 220, 62, 85), const Color.fromARGB(255, 229, 71, 121)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: GroceryAppColors.tela.withOpacity(0.3),
                          spreadRadius: 3,
                          blurRadius: 10,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        const Icon(
                          Icons.diamond,
                          color: Colors.white,
                          size: 40,
                        ),
                        const SizedBox(height: 10),
                        const Text(
                          "Membership Plans",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          prime == "Active" ? "Premium Member" : "Join Today",
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.9),
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Membership Status Card
                  prime == "Active"
                      ? Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [
                              BoxShadow(
                                color: GroceryAppColors.tela.withOpacity(0.15),
                                spreadRadius: 3,
                                blurRadius: 15,
                                offset: const Offset(0, 5),
                              ),
                            ],
                          ),
                          child: Column(
                            children: [
                              // Active Plan Header
                              Container(
                                height: 80,
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [
                                      GroceryAppColors.tela,
                                      GroceryAppColors.telamoredeep
                                    ],
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                  ),
                                  borderRadius: const BorderRadius.only(
                                    topLeft: Radius.circular(20),
                                    topRight: Radius.circular(20),
                                  ),
                                ),
                                child: Center(
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      const Icon(
                                        Icons.stars,
                                        color: Colors.white,
                                        size: 24,
                                      ),
                                      const SizedBox(width: 10),
                                      Text(
                                        name != null && name!.isNotEmpty
                                            ? name!
                                            : "Premium Plan",
                                        style: const TextStyle(
                                          fontSize: 20,
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      const SizedBox(width: 10),
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 8, vertical: 4),
                                        decoration: BoxDecoration(
                                          color: Colors.white.withOpacity(0.2),
                                          borderRadius:
                                              BorderRadius.circular(12),
                                        ),
                                        child: const Text(
                                          "ACTIVE",
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 12,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),

                              // Plan Details
                              Padding(
                                padding: const EdgeInsets.all(20),
                                child: Column(
                                  children: [
                                    // Benefits Grid
                                    if (joinFee != null && joinFee!.isNotEmpty)
                                      _buildBenefitRow(
                                        Icons.attach_money,
                                        "Join Fee",
                                        "₹$joinFee",
                                        Colors.blue,
                                      ),

                                    if (validity != null &&
                                        validity!.isNotEmpty)
                                      _buildBenefitRow(
                                        Icons.timer,
                                        "Validity",
                                        "$validity days",
                                        Colors.orange,
                                      ),

                                    if (joinBonus != null &&
                                        joinBonus!.isNotEmpty)
                                      _buildBenefitRow(
                                        Icons.card_giftcard,
                                        "Join Bonus",
                                        "₹$joinBonus",
                                        Colors.green,
                                      ),

                                    if (djoingiTargert != null &&
                                        djoingiTargert!.isNotEmpty)
                                      _buildBenefitRow(
                                        Icons.trending_up,
                                        "Joining Target",
                                        "₹$djoingiTargert",
                                        Colors.purple,
                                      ),

                                    if (djoingiBonus != null &&
                                        djoingiBonus!.isNotEmpty)
                                      _buildBenefitRow(
                                        Icons.monetization_on,
                                        "Joining Bonus",
                                        "₹$djoingiBonus",
                                        Colors.teal,
                                      ),

                                    // Description
                                    if (discription != null &&
                                        discription!.isNotEmpty)
                                      Container(
                                        width: double.infinity,
                                        padding: const EdgeInsets.all(16),
                                        margin: const EdgeInsets.only(top: 15),
                                        decoration: BoxDecoration(
                                          color: GroceryAppColors.tela.withOpacity(0.05),
                                          borderRadius:
                                              BorderRadius.circular(12),
                                          border: Border.all(
                                            color: GroceryAppColors.tela
                                                .withOpacity(0.3),
                                          ),
                                        ),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Row(
                                              children: [
                                                Icon(
                                                  Icons.info_outline,
                                                  color: GroceryAppColors.telamoredeep,
                                                  size: 20,
                                                ),
                                                const SizedBox(width: 8),
                                                Text(
                                                  "Plan Details",
                                                  style: TextStyle(
                                                    fontSize: 16,
                                                    fontWeight: FontWeight.bold,
                                                    color: GroceryAppColors.telamoredeep,
                                                  ),
                                                ),
                                              ],
                                            ),
                                            const SizedBox(height: 8),
                                            Text(
                                              discription!,
                                              style: TextStyle(
                                                fontSize: 14,
                                                color: Colors.grey[700],
                                                height: 1.5,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                  ],
                                ),
                              ),

                              // Action Button
                              if (widget.appbarbool == false)
                                Padding(
                                  padding:
                                      const EdgeInsets.fromLTRB(20, 0, 20, 20),
                                  child: Container(
                                    width: double.infinity,
                                    height: 50,
                                    decoration: BoxDecoration(
                                      gradient: LinearGradient(
                                        colors: [
                                          GroceryAppColors.tela,
                                          GroceryAppColors.telamoredeep
                                        ],
                                        begin: Alignment.centerLeft,
                                        end: Alignment.centerRight,
                                      ),
                                      borderRadius: BorderRadius.circular(25),
                                      boxShadow: [
                                        BoxShadow(
                                          color: GroceryAppColors.tela.withOpacity(0.3),
                                          spreadRadius: 2,
                                          blurRadius: 8,
                                          offset: const Offset(0, 3),
                                        ),
                                      ],
                                    ),
                                    child: ElevatedButton(
                                      onPressed: () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                              builder: (context) =>
                                                  ActiveMembership(
                                                      mId ?? "", true)),
                                        );
                                      },
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: Colors.transparent,
                                        shadowColor: Colors.transparent,
                                        shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(25)),
                                      ),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Icon(
                                            prime == "Active"
                                                ? Icons.upgrade
                                                : Icons.add,
                                            color: Colors.white,
                                            size: 20,
                                          ),
                                          const SizedBox(width: 8),
                                          Text(
                                            prime == "Active"
                                                ? "Upgrade Plan"
                                                : "ADD Plan",
                                            style: const TextStyle(
                                              fontSize: 16,
                                              color: Colors.white,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        )
                      : Container(
                          padding: const EdgeInsets.all(30),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.withOpacity(0.1),
                                spreadRadius: 3,
                                blurRadius: 15,
                                offset: const Offset(0, 5),
                              ),
                            ],
                          ),
                          child: Column(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(20),
                                decoration: BoxDecoration(
                                  color: GroceryAppColors.tela.withOpacity(0.1),
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(
                                  Icons.card_membership,
                                  size: 50,
                                  color: GroceryAppColors.tela,
                                ),
                              ),
                              const SizedBox(height: 20),
                              Text(
                                "No Active Plans",
                                style: TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                  color: GroceryAppColors.telamoredeep,
                                ),
                              ),
                              const SizedBox(height: 10),
                              Text(
                                "Join our premium membership to unlock exclusive benefits and offers!",
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 16,
                                  color: Colors.grey[600],
                                  height: 1.5,
                                ),
                              ),
                              const SizedBox(height: 25),
                              Container(
                                width: double.infinity,
                                height: 50,
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [
                                      const Color.fromARGB(255, 218, 97, 141),
                                      const Color.fromARGB(255, 206, 67, 121)
                                    ],
                                    begin: Alignment.centerLeft,
                                    end: Alignment.centerRight,
                                  ),
                                  borderRadius: BorderRadius.circular(25),
                                  boxShadow: [
                                    BoxShadow(
                                      color: const Color.fromARGB(255, 230, 86, 139).withOpacity(0.3),
                                      spreadRadius: 2,
                                      blurRadius: 8,
                                      offset: const Offset(0, 3),
                                    ),
                                  ],
                                ),
                                child: ElevatedButton(
                                  onPressed: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) =>
                                              ActiveMembership("", true)),
                                    );
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: const Color.fromARGB(0, 202, 71, 112),
                                    shadowColor: const Color.fromARGB(0, 209, 112, 155),
                                    shape: RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadius.circular(25)),
                                  ),
                                  child: const Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(
                                        Icons.star,
                                        color: Colors.white,
                                        size: 20,
                                      ),
                                      SizedBox(width: 8),
                                      Text(
                                        "Activate Membership",
                                        style: TextStyle(
                                          fontSize: 16,
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ],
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
        ));
  }

  Widget _buildBenefitRow(
      IconData icon, String title, String value, Color iconColor) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: iconColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              icon,
              color: iconColor,
              size: 20,
            ),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 16,
                color: Color(0xFF2E7D32),
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              fontSize: 16,
              color: Color(0xFF1B5E20),
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget setContainer(String title, String value) {
    return Container(
      //  margin: EdgeInsets.only(left: 10, top: 2),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: <Widget>[
          Padding(
            padding: EdgeInsets.all(2.0),
            child: Text(
              title != null ? title : "",
              style: TextStyle(
                  fontSize: 16,
                  color: Colors.black,
                  fontWeight: FontWeight.bold),
            ),
          ),
          Padding(
            padding: EdgeInsets.all(2.0),
            child: Text(
              value != null ? value : "",
              style: TextStyle(
                fontSize: 16,
                color: Colors.black,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
// import 'dart:developer';
// import 'package:flutter/material.dart';
// import 'package:royalmart/General/AppConstant.dart';
// import 'package:royalmart/grocery/screen/active_membership.dart';

// import 'package:shared_preferences/shared_preferences.dart';

// class MembershipList extends StatefulWidget {
//   bool showaAppbar;
//   MembershipList({@required this.showaAppbar}) : super();
//   @override
//   _MembershipListState createState() => _MembershipListState();
// }

// class _MembershipListState extends State<MembershipList> {
//   // List<UserAddress> memberships = new List<UserAddress>();
//   bool _status = false;
//   String name = "";
//   String joinBonus = "";
//   String joinFee = "";
//   String validity = "";
//   String djoingiTargert = "";
//   String djoingiBonus = "";
//   String discription = "";
//   String prime = "";
//   String mId = "";

//   @override
//   void initState() {
//     getData();
//     super.initState();
//   }

//   getData() async {
//     SharedPreferences pref = await SharedPreferences.getInstance();
//     setState(() {
//       name = pref.getString("mname");
//       joinBonus = pref.getString("mBonus");
//       joinFee = pref.getString("mJfee");
//       discription = pref.getString("mDiscription");
//       validity = pref.getString("mvalidity");
//       djoingiBonus = pref.getString("mDjoinAmount");
//       djoingiTargert = pref.getString("mDjoin");
//       prime = pref.getString("prime");
//       mId = pref.getString("mID");
//     });
//     log(name);
//     log(joinBonus);
//     log(discription);
//     log(joinFee);
//     log(validity);
//     log(djoingiTargert);
//     log(djoingiBonus);
//     log(prime);
//     log(mId);
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//         appBar: widget.showaAppbar == null
//             ? AppBar(
//                 backgroundColor: FoodAppColors.tela,
//                 actions: <Widget>[
//                   Container(
//                     margin: EdgeInsets.all(8.0),
//                     child: RaisedButton(
//                       onPressed: () {
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                               builder: (context) =>
//                                   ActiveMembership(mId ?? "")),
//                         );
//                       },
//                       color: FoodAppColors.telamoredeep,
//                       shape: new RoundedRectangleBorder(
//                           borderRadius: new BorderRadius.circular(20.0)),
//                       child: Text(
//                         prime == "Active" ? "Upgrade" : "ADD",
//                         style: TextStyle(
//                           fontSize: 12,
//                           color: Colors.white,
//                         ),
//                       ),
//                     ),
//                   ),
//                 ],
//                 leading: IconButton(
//                     color: Colors.white,
//                     icon: Icon(
//                       Icons.arrow_back,
//                       color: Colors.white,
//                     ),
//                     onPressed: () {
//                       Navigator.pop(context);
//                     }),
//                 title: Text(
//                   "Active Plan",
//                   style: TextStyle(color: Colors.white, fontSize: 18),
//                 ),
//               )
//             : null,
//         body: prime == "Active"
//             ? Container(
//                 height: 350,
//                 child: Card(
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(20),
//                   ),
//                   elevation: 10.0,
//                   child: Column(
//                     mainAxisAlignment: MainAxisAlignment.start,
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: <Widget>[
//                       name != null
//                           ? Container(
//                               height: 50,
//                               color: Colors.green,
//                               child: Row(
//                                 mainAxisAlignment: MainAxisAlignment.center,
//                                 children: <Widget>[
//                                   Text(
//                                     name != null ? name : "",
//                                     style: TextStyle(
//                                       fontSize: 16,
//                                       color: Colors.white,
//                                       fontWeight: FontWeight.bold,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             )
//                           : Row(),
//                       SizedBox(
//                         height: 10,
//                       ),
//                       Padding(
//                         padding: const EdgeInsets.symmetric(horizontal: 10),
//                         child: Column(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             joinFee.length != null
//                                 ? Row(
//                                     mainAxisAlignment:
//                                         MainAxisAlignment.spaceBetween,
//                                     crossAxisAlignment:
//                                         CrossAxisAlignment.center,
//                                     children: <Widget>[
//                                       Text(
//                                         "JoinFee",
//                                         style: TextStyle(
//                                             fontSize: 16,
//                                             color: Colors.black,
//                                             fontWeight: FontWeight.bold),
//                                       ),
//                                       Text(
//                                         joinFee != null ? "₹$joinFee" : "",
//                                         style: TextStyle(
//                                             fontSize: 16,
//                                             color: Colors.black,
//                                             fontWeight: FontWeight.bold),
//                                       ),
//                                     ],
//                                   )
//                                 : Container(
//                                     height: 0,
//                                   ),
//                             Divider(
//                               thickness: 1,
//                             ),
//                             validity.length != null
//                                 ? Row(
//                                     mainAxisAlignment:
//                                         MainAxisAlignment.spaceBetween,
//                                     crossAxisAlignment:
//                                         CrossAxisAlignment.center,
//                                     children: <Widget>[
//                                       Text(
//                                         "Validity",
//                                         style: TextStyle(
//                                             fontSize: 16,
//                                             color: Colors.black,
//                                             fontWeight: FontWeight.bold),
//                                       ),
//                                       Text(
//                                         validity != null
//                                             ? "$validity days"
//                                             : "",
//                                         style: TextStyle(
//                                             fontSize: 16,
//                                             color: Colors.black,
//                                             fontWeight: FontWeight.bold),
//                                       ),
//                                     ],
//                                   )
//                                 : Container(
//                                     height: 0,
//                                   ),
//                             Divider(
//                               thickness: 1,
//                             ),
//                             joinBonus.length != null
//                                 ? Row(
//                                     mainAxisAlignment:
//                                         MainAxisAlignment.spaceBetween,
//                                     crossAxisAlignment:
//                                         CrossAxisAlignment.center,
//                                     children: <Widget>[
//                                       Text(
//                                         "JoinBonus",
//                                         style: TextStyle(
//                                             fontSize: 16,
//                                             color: Colors.black,
//                                             fontWeight: FontWeight.bold),
//                                       ),
//                                       Text(
//                                         joinBonus != null ? "₹$joinBonus" : "",
//                                         style: TextStyle(
//                                             fontSize: 16,
//                                             color: Colors.black,
//                                             fontWeight: FontWeight.bold),
//                                       ),
//                                     ],
//                                   )
//                                 : Container(
//                                     height: 0,
//                                   ),
//                             Divider(
//                               thickness: 1,
//                             ),
//                           ],
//                         ),
//                       ),
//                       // Divider(
//                       //       thickness: 1,
//                       //     ),

//                       djoingiTargert.length != null
//                           ? Padding(
//                               padding:
//                                   const EdgeInsets.symmetric(horizontal: 10),
//                               child: Row(
//                                 mainAxisAlignment:
//                                     MainAxisAlignment.spaceBetween,
//                                 crossAxisAlignment: CrossAxisAlignment.center,
//                                 children: <Widget>[
//                                   Text(
//                                     "Direct Joining Target",
//                                     style: TextStyle(
//                                         fontSize: 16,
//                                         color: Colors.black,
//                                         fontWeight: FontWeight.bold),
//                                   ),
//                                   Text(
//                                     djoingiTargert != null
//                                         ? "₹$djoingiTargert"
//                                         : "",
//                                     style: TextStyle(
//                                         fontSize: 16,
//                                         color: Colors.black,
//                                         fontWeight: FontWeight.bold),
//                                   ),
//                                 ],
//                               ),
//                             )
//                           : Container(
//                               height: 0,
//                             ),
//                       Padding(
//                         padding: const EdgeInsets.symmetric(horizontal: 10),
//                         child: Divider(
//                           thickness: 1,
//                         ),
//                       ),

//                       djoingiBonus.length != null
//                           ? Padding(
//                               padding:
//                                   const EdgeInsets.symmetric(horizontal: 10),
//                               child: Row(
//                                 mainAxisAlignment:
//                                     MainAxisAlignment.spaceBetween,
//                                 crossAxisAlignment: CrossAxisAlignment.center,
//                                 children: <Widget>[
//                                   Text(
//                                     "Direct Joining Bonus",
//                                     style: TextStyle(
//                                         fontSize: 16,
//                                         color: Colors.black,
//                                         fontWeight: FontWeight.bold),
//                                   ),
//                                   Text(
//                                     djoingiBonus != null
//                                         ? "₹$djoingiBonus"
//                                         : "",
//                                     style: TextStyle(
//                                         fontSize: 16,
//                                         color: Colors.black,
//                                         fontWeight: FontWeight.bold),
//                                   ),
//                                 ],
//                               ),
//                             )
//                           : Container(
//                               height: 0,
//                             ),
//                       Padding(
//                         padding: const EdgeInsets.symmetric(horizontal: 10),
//                         child: Divider(
//                           thickness: 1,
//                         ),
//                       ),
//                       SizedBox(
//                         height: 10,
//                       ),
//                       Padding(
//                         padding: const EdgeInsets.symmetric(horizontal: 10),
//                         child: Container(
//                           child: Row(
//                             mainAxisAlignment: MainAxisAlignment.end,
//                             children: <Widget>[
//                               Expanded(
//                                 child: Text(
//                                   discription != null ? "$discription" : "",
//                                   style: TextStyle(
//                                       fontSize: 14,
//                                       color: Colors.black,
//                                       fontWeight: FontWeight.bold),
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                       )
//                     ],
//                   ),
//                 ),
//               )
//             : Center(
//                 child: Column(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     Text("No Active Plans Click On👇"),
//                     SizedBox(
//                       height: 5,
//                     ),
//                     ElevatedButton(
//                       onPressed: () {
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                               builder: (context) => ActiveMembership("")),
//                         );
//                       },
//                       child: Text("Activate here"),
//                     )
//                   ],
//                 ),
//               ));
//   }

//   Widget setContainer(String title, String value) {
//     return Container(
//       //  margin: EdgeInsets.only(left: 10, top: 2),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: <Widget>[
//           Padding(
//             padding: EdgeInsets.all(2.0),
//             child: Text(
//               title != null ? title : "",
//               style: TextStyle(
//                   fontSize: 16,
//                   color: Colors.black,
//                   fontWeight: FontWeight.bold),
//             ),
//           ),
//           Padding(
//             padding: EdgeInsets.all(2.0),
//             child: Text(
//               value != null ? value : "",
//               style: TextStyle(
//                 fontSize: 16,
//                 color: Colors.black,
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
