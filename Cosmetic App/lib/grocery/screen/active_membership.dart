import 'dart:convert';
import 'dart:developer';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import 'package:royalmart/grocery/General/Home.dart';
import 'package:royalmart/grocery/model/check_plan_active.dart';
import 'package:royalmart/grocery/screen/screen_memebership.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../dbhelper/database_helper.dart';
import '../../model/RegisterModel.dart';
import '../../model/active_membership_model.dart';
import '../General/AppConstant.dart';

class ActiveMembership extends StatefulWidget {
  const ActiveMembership(this.mId, this.appbarbool) : super();
  final String mId;
  final bool appbarbool;
  @override
  _ActiveMembershipState createState() => _ActiveMembershipState();
}

class _ActiveMembershipState extends State<ActiveMembership> {
  List<MembershipPlan> memberships = <MembershipPlan>[];

  bool isLoading = false;
  bool _status = false;
  @override
  void initState() {
    super.initState();
    setState(() {
      isLoading = true;
    });
    checkPlanActivate();
    getMembershipsList().then((usersFromServe) {
      setState(() {
        memberships = usersFromServe!;
        print(memberships.toString());
        isLoading = false;
      });
    });
// log(membership_id);
//     log("mid acti" + membership_id);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 220, 84, 147).withOpacity(0.05),
      appBar: widget.appbarbool == true
          ? AppBar(
              elevation: 0,
              flexibleSpace: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      const Color.fromARGB(255, 224, 80, 123),
                      const Color.fromARGB(255, 220, 63, 118),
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
                  icon: Icon(
                    Icons.arrow_back_ios_new,
                    color: Colors.white,
                    size: 20,
                  ),
                  onPressed: () {
                    Navigator.pop(context);
                  },
                ),
              ),
              title: Row(
                children: [
                  Container(
                    padding: EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      Icons.workspace_premium_outlined,
                      color: Colors.white,
                      size: 20,
                    ),
                  ),
                  SizedBox(width: 12),
                  Text(
                    "Membership Plans",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.5,
                    ),
                  ),
                ],
              ),
            )
          : null,
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              const Color.fromARGB(255, 228, 51, 119).withOpacity(0.05),
              const Color.fromARGB(255, 185, 57, 92),
            ],
          ),
        ),
        child: isLoading == true
            ? Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            const Color.fromARGB(255, 223, 61, 139).withOpacity(0.1),
                            const Color.fromARGB(255, 218, 59, 123).withOpacity(0.1),
                          ],
                        ),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: CircularProgressIndicator(
                        color: const Color.fromARGB(255, 215, 46, 127),
                        strokeWidth: 3,
                      ),
                    ),
                    SizedBox(height: 16),
                    Text(
                      "Loading membership plans...",
                      style: TextStyle(
                        color: GroceryAppColors.telamoredeep,
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              )
            : memberships.isEmpty
                ? Center(
                    child: Container(
                      padding: EdgeInsets.all(32),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            padding: EdgeInsets.all(24),
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [
                                  const Color.fromARGB(255, 219, 74, 130).withOpacity(0.1),
                                  const Color.fromARGB(255, 220, 63, 118).withOpacity(0.05),
                                     
                                ],
                              ),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Icon(
                              Icons.card_membership_outlined,
                              size: 64,
                              color: GroceryAppColors.tela,
                            ),
                          ),
                          SizedBox(height: 24),
                          Text(
                            "No Membership Plans",
                            style: TextStyle(
                              fontSize: 20,
                              color: GroceryAppColors.telamoredeep,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 8),
                          Text(
                            "Check back later for exciting plans",
                            style: TextStyle(
                              fontSize: 14,
                              color: GroceryAppColors.tela,
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                : Column(
                    children: [
                      // Premium Header Section
                      Container(
                        margin: EdgeInsets.all(16),
                        padding: EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.centerLeft,
                            end: Alignment.centerRight,
                            colors: [
                              Colors.white,
                              GroceryAppColors.tela.withOpacity(0.05),
                            ],
                          ),
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: GroceryAppColors.tela.withOpacity(0.15),
                              blurRadius: 15,
                              offset: Offset(0, 5),
                            ),
                          ],
                        ),
                        child: Row(
                          children: [
                            Container(
                              padding: EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [
                                    const Color.fromARGB(255, 220, 63, 118),
                                    const Color.fromARGB(255, 219, 84, 147),
                                  ],
                                ),
                                borderRadius: BorderRadius.circular(15),
                                boxShadow: [
                                  BoxShadow(
                                    color:
                                        GroceryAppColors.tela.withOpacity(0.3),
                                    blurRadius: 8,
                                    offset: Offset(0, 4),
                                  ),
                                ],
                              ),
                              child: Icon(
                                Icons.diamond_outlined,
                                color: Colors.white,
                                size: 28,
                              ),
                            ),
                            SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Premium Memberships",
                                    style: TextStyle(
                                      color: GroceryAppColors.telamoredeep,
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  SizedBox(height: 4),
                                  Text(
                                    "Unlock exclusive benefits and rewards",
                                    style: TextStyle(
                                      color: GroceryAppColors.tela,
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),

                      // Membership Plans List
                      Expanded(
                        child: ListView.builder(
                          padding: EdgeInsets.symmetric(horizontal: 16),
                          itemCount: memberships.length,
                          itemBuilder: (BuildContext context, int index) {
                            final membership = memberships[index];
                            final isActive = membership_id == membership.memId;

                            return Container(
                              margin: EdgeInsets.only(bottom: 20),
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                  colors: isActive
                                      ? [
                                          const Color.fromARGB(255, 220, 63, 118),
                                          const Color.fromARGB(255, 239, 58, 127)
                                        ]
                                      : [Colors.white, Color(0xFFFAFAFA)],
                                ),
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(
                                  color: isActive
                                      ? Colors.transparent
                                      : GroceryAppColors.tela.withOpacity(0.1),
                                  width: 2,
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: isActive
                                        ? GroceryAppColors.tela.withOpacity(0.3)
                                        : Colors.black.withOpacity(0.08),
                                    blurRadius: 15,
                                    offset: Offset(0, 8),
                                  ),
                                ],
                              ),
                              child: Column(
                                children: [
                                  // Plan Header
                                  Container(
                                    padding: EdgeInsets.all(20),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.only(
                                        topLeft: Radius.circular(20),
                                        topRight: Radius.circular(20),
                                      ),
                                    ),
                                    child: Row(
                                      children: [
                                        Container(
                                          padding: EdgeInsets.all(12),
                                          decoration: BoxDecoration(
                                            color: isActive
                                                ? Colors.white.withOpacity(0.2)
                                                : GroceryAppColors.tela
                                                    .withOpacity(0.1),
                                            borderRadius:
                                                BorderRadius.circular(15),
                                          ),
                                          child: Icon(
                                            isActive
                                                ? Icons.verified_outlined
                                                : Icons.diamond_outlined,
                                            color: isActive
                                                ? Colors.white
                                                : const Color.fromARGB(255, 208, 57, 105),
                                            size: 24,
                                          ),
                                        ),
                                        SizedBox(width: 16),
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                membership.name ??
                                                    "Premium Plan",
                                                style: TextStyle(
                                                  fontSize: 20,
                                                  color: isActive
                                                      ? Colors.white
                                                      : Color(0xFF2E2E2E),
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                              if (isActive) ...[
                                                SizedBox(height: 4),
                                                Container(
                                                  padding: EdgeInsets.symmetric(
                                                      horizontal: 8,
                                                      vertical: 4),
                                                  decoration: BoxDecoration(
                                                    color: Colors.white
                                                        .withOpacity(0.2),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            12),
                                                  ),
                                                  child: Text(
                                                    "ACTIVE PLAN",
                                                    style: TextStyle(
                                                      fontSize: 10,
                                                      color: Colors.white,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      letterSpacing: 1,
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ],
                                          ),
                                        ),
                                        // Activate Button
                                        Container(
                                          padding: EdgeInsets.symmetric(
                                              horizontal: 20, vertical: 12),
                                          decoration: BoxDecoration(
                                            gradient: isActive
                                                ? LinearGradient(colors: [
                                                    Colors.white
                                                        .withOpacity(0.3),
                                                    Colors.white
                                                        .withOpacity(0.2)
                                                  ])
                                                : LinearGradient(colors: [
                                                    GroceryAppColors.tela,
                                                    GroceryAppColors
                                                        .telamoredeep
                                                  ]),
                                            borderRadius:
                                                BorderRadius.circular(25),
                                            boxShadow: [
                                              BoxShadow(
                                                color: (isActive
                                                        ? Colors.white
                                                        : GroceryAppColors.tela)
                                                    .withOpacity(0.3),
                                                blurRadius: 8,
                                                offset: Offset(0, 4),
                                              ),
                                            ],
                                          ),
                                          child: InkWell(
                                            onTap: () {
                                              if (isActive) {
                                                showLongToast(
                                                    "Plan Already Activated");
                                              } else if (membership_id != "" &&
                                                  membership_id!.isNotEmpty) {
                                                showLongToast(
                                                    "Please Try After Validity Expires...");
                                              } else {
                                                activeConfirmation(
                                                    membership_id ?? "",
                                                    membership.memId ?? "",
                                                    membership.name ?? "",
                                                    membership.joinBonus ?? "",
                                                    membership.joinFee ?? "",
                                                    membership.description ??
                                                        "",
                                                    membership.validity ?? "",
                                                    membership.xMemJoin ?? "",
                                                    membership.xMemJoinBunus ??
                                                        "");
                                              }
                                            },
                                            child: Text(
                                              isActive
                                                  ? "ACTIVATED"
                                                  : "ACTIVATE",
                                              style: TextStyle(
                                                fontSize: 12,
                                                color: isActive
                                                    ? Colors.white
                                                    : Colors.white,
                                                fontWeight: FontWeight.bold,
                                                letterSpacing: 0.5,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),

                                  // Plan Details
                                  Container(
                                    padding: EdgeInsets.all(20),
                                    child: Column(
                                      children: [
                                        // Benefits Grid
                                        if (membership.joinFee != null)
                                          _buildBenefitRow(
                                            icon: Icons.payment_outlined,
                                            title: "Join Fee",
                                            value: "₹${membership.joinFee}",
                                            isActive: isActive,
                                          ),
                                        if (membership.validity != null)
                                          _buildBenefitRow(
                                            icon: Icons.schedule_outlined,
                                            title: "Validity",
                                            value:
                                                "${membership.validity} days",
                                            isActive: isActive,
                                          ),
                                        if (membership.joinBonus != null)
                                          _buildBenefitRow(
                                            icon: Icons.card_giftcard_outlined,
                                            title: "Join Bonus",
                                            value: "₹${membership.joinBonus}",
                                            isActive: isActive,
                                          ),
                                        if (membership.xMemJoin != null)
                                          _buildBenefitRow(
                                            icon: Icons.group_add_outlined,
                                            title: "Direct Joining Target",
                                            value: "${membership.xMemJoin}",
                                            isActive: isActive,
                                          ),
                                        if (membership.xMemJoinBunus != null)
                                          _buildBenefitRow(
                                            icon:
                                                Icons.monetization_on_outlined,
                                            title: "Direct Joining Bonus",
                                            value:
                                                "₹${membership.xMemJoinBunus}",
                                            isActive: isActive,
                                          ),

                                        if (membership.description != null) ...[
                                          SizedBox(height: 16),
                                          Container(
                                            width: double.infinity,
                                            padding: EdgeInsets.all(16),
                                            decoration: BoxDecoration(
                                              color: isActive
                                                  ? Colors.white
                                                      .withOpacity(0.1)
                                                  : GroceryAppColors.tela
                                                      .withOpacity(0.05),
                                              borderRadius:
                                                  BorderRadius.circular(12),
                                              border: Border.all(
                                                color: isActive
                                                    ? Colors.white
                                                        .withOpacity(0.2)
                                                    : GroceryAppColors.tela
                                                        .withOpacity(0.2),
                                                width: 1,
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
                                                      color: isActive
                                                          ? Colors.white
                                                          : GroceryAppColors
                                                              .tela,
                                                      size: 16,
                                                    ),
                                                    SizedBox(width: 8),
                                                    Text(
                                                      "Description:",
                                                      style: TextStyle(
                                                        fontSize: 14,
                                                        color: isActive
                                                            ? Colors.white
                                                            : GroceryAppColors
                                                                .telamoredeep,
                                                        fontWeight:
                                                            FontWeight.w600,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                                SizedBox(height: 8),
                                                Text(
                                                  membership.description!,
                                                  style: TextStyle(
                                                    fontSize: 13,
                                                    color: isActive
                                                        ? Colors.white
                                                            .withOpacity(0.9)
                                                        : Color(0xFF666666),
                                                    height: 1.4,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
      ),
    );
  }

  Widget _buildBenefitRow({
    required IconData icon,
    required String title,
    required String value,
    required bool isActive,
  }) {
    return Container(
      margin: EdgeInsets.only(bottom: 12),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isActive
            ? Colors.white.withOpacity(0.1)
            : GroceryAppColors.tela.withOpacity(0.05),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isActive
              ? Colors.white.withOpacity(0.2)
              : GroceryAppColors.tela.withOpacity(0.1),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: isActive
                  ? Colors.white.withOpacity(0.2)
                  : GroceryAppColors.tela.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              icon,
              color: isActive ? Colors.white : GroceryAppColors.telamoredeep,
              size: 20,
            ),
          ),
          SizedBox(width: 16),
          Expanded(
            child: Text(
              title,
              style: TextStyle(
                fontSize: 14,
                color: isActive ? Colors.white : Color(0xFF2E2E2E),
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: 14,
              color: isActive ? Colors.white : GroceryAppColors.telamoredeep,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  //---------------------------------------CONFORMATION POPUP------------------------------//

  void activeConfirmation(
      String mId,
      String planID,
      String mname,
      String mBonus,
      String mJfee,
      String mDiscription,
      String mvalidity,
      String mDjoinAmount,
      String mDjoin) async {
    await showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          backgroundColor: Colors.transparent,
          child: Container(
            padding: EdgeInsets.all(24),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.white,
                  GroceryAppColors.tela.withOpacity(0.05),
                ],
              ),
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 20,
                  offset: Offset(0, 10),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Confirmation Icon
                Container(
                  padding: EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        GroceryAppColors.tela,
                        GroceryAppColors.telamoredeep,
                      ],
                    ),
                    borderRadius: BorderRadius.circular(25),
                    boxShadow: [
                      BoxShadow(
                        color: GroceryAppColors.tela.withOpacity(0.3),
                        blurRadius: 15,
                        offset: Offset(0, 5),
                      ),
                    ],
                  ),
                  child: Icon(
                    Icons.help_outline,
                    color: Colors.white,
                    size: 32,
                  ),
                ),

                SizedBox(height: 20),

                // Title
                Text(
                  "CONFIRMATION",
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: GroceryAppColors.telamoredeep,
                    letterSpacing: 1,
                  ),
                ),

                SizedBox(height: 16),

                // Warning if plan already exists
                if (mId.isNotEmpty) ...[
                  Container(
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Color(0xFFFFEB3B).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: Color(0xFFFFEB3B).withOpacity(0.3),
                        width: 1,
                      ),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.warning_outlined,
                          color: Color(0xFFFF9800),
                          size: 20,
                        ),
                        SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            "Plan Already Activated!",
                            style: TextStyle(
                              fontSize: 16,
                              color: Color(0xFFFF9800),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 16),
                ],

                // Question
                Container(
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: GroceryAppColors.tela.withOpacity(0.05),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    mId.isEmpty
                        ? "Are you sure you want to activate this plan?"
                        : "Are you sure you want to activate the new plan?",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 16,
                      color: Color(0xFF2E2E2E),
                      height: 1.4,
                    ),
                  ),
                ),

                SizedBox(height: 24),

                // Action Buttons
                Row(
                  children: [
                    // Cancel Button
                    Expanded(
                      child: Container(
                        height: 48,
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: GroceryAppColors.tela,
                            width: 2,
                          ),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Material(
                          color: Colors.transparent,
                          child: InkWell(
                            onTap: () {
                              Navigator.pop(context);
                            },
                            borderRadius: BorderRadius.circular(12),
                            child: Center(
                              child: Text(
                                "CANCEL",
                                style: TextStyle(
                                  fontSize: 16,
                                  color: GroceryAppColors.tela,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 0.5,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),

                    SizedBox(width: 16),

                    // Confirm Button
                    Expanded(
                      child: Container(
                        height: 48,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              GroceryAppColors.tela,
                              GroceryAppColors.telamoredeep,
                            ],
                          ),
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                              color: GroceryAppColors.tela.withOpacity(0.3),
                              blurRadius: 8,
                              offset: Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Material(
                          color: Colors.transparent,
                          child: InkWell(
                            onTap: () {
                              Navigator.pop(context);
                              activatePlan(
                                  planID,
                                  mname,
                                  mBonus,
                                  mJfee,
                                  mDiscription,
                                  mvalidity,
                                  mDjoinAmount,
                                  mDjoin);
                            },
                            borderRadius: BorderRadius.circular(12),
                            child: Center(
                              child: Text(
                                "ACTIVATE",
                                style: TextStyle(
                                  fontSize: 16,
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 0.5,
                                ),
                              ),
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

  //---------------------------------------CONFORMATION POPUP EXIT------------------------------//

  //-------------------------------------ACTIVATE PLAN POST METHODE--------------------------------//

  Future activatePlan(
      String planID,
      String mname,
      String mBonus,
      String mJfee,
      String mDiscription,
      String mvalidity,
      String mDjoinAmount,
      String mDjoin) async {
    SharedPreferences pref = await SharedPreferences.getInstance();

    var username = pref.getString("mobile");
    log(username.toString());
    var map = new Map<String, dynamic>();
    map['shop_id'] = GroceryAppConstant.Shop_id;
    map['username'] = username;
    map['plan_id'] = planID;

    String link = GroceryAppConstant.base_url + "api/userMemAct.php";

    print("link =====> $link");

    log("link =====> ${map.toString()}");
    final response = await http.post(Uri.parse(link), body: map);
    log("response =====> ${response.body.toString()}");
    if (response.statusCode == 200) {
      log("response =====> ${response.body.toString()}");
      final jsonBody = json.decode(response.body);
      // OtpModal user = OtpModal.fromJson(jsonDecode(response.body));
      if (jsonBody['success'] == "true") {
        showLongToast(jsonBody['message'] ?? "");
        setState(() {
          pref.setString("mname", mname);
          pref.setString("mBonus", mBonus);
          pref.setString("mJfee", mJfee);
          pref.setString("mDiscription", mDiscription);
          pref.setString("mvalidity", mvalidity);
          pref.setString("mDjoinAmount", mDjoinAmount);
          pref.setString("mDjoin", mDjoin);
          pref.setString("prime", "Active");
          pref.setString("mID", planID);
          GroceryAppConstant.mid = planID;
        });
        //Navigator.pop(context);
        // Navigator.pop(context);
        Navigator.of(context).pushReplacement(
            MaterialPageRoute(builder: (context) => GroceryApp()));
      } else {
        showLongToast(jsonBody['message'] ?? "");
      }
    } else
      throw Exception("Unable to get Employee list");
  }

  String? membership_id = '';
  Future checkPlanActivate() async {
    SharedPreferences pref = await SharedPreferences.getInstance();

    var username = pref.getString("mobile");
    log(username.toString());
    var map = new Map<String, dynamic>();
    map['shop_id'] = GroceryAppConstant.Shop_id;
    map['username'] = username;

    String link = GroceryAppConstant.base_url + "api/user_mlm_plan.php";

    final response = await http.post(Uri.parse(link), body: map);
    log(response.body.toString() + map.toString() + link.toString());
    if (response.statusCode == 200) {
      CheckPlanActive user =
          CheckPlanActive.fromJson(jsonDecode(response.body));
      log("idvs  res" + response.body.toString());
      if (user.success == "true") {
        membership_id = user.membershipId;
        log("idvs" + membership_id.toString());
      }
    } else
      throw Exception("Unable to get Employee list");
  }

  //-------------------------------------ACTIVATE PLAN POST METHODE EXIT--------------------------------//
}

class string {}
