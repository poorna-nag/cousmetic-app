import 'dart:convert';
import 'dart:developer';
import 'package:flutter/services.dart';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:http/http.dart' as http;
import 'package:royalmart/Auth/forgetPassword.dart';
import 'package:royalmart/Auth/signup.dart';
import 'package:royalmart/Auth/widgets/CustomeAppBar1.dart';
import 'package:royalmart/Auth/widgets/custom_shape.dart';
import 'package:royalmart/Auth/widgets/customappbar.dart';
import 'package:royalmart/Auth/widgets/responsive_ui.dart';
import 'package:royalmart/Auth/widgets/textformfield.dart';
import 'package:royalmart/General/AppConstant.dart';
import 'package:royalmart/grocery/General/AppConstant.dart';
import 'package:royalmart/grocery/General/Home.dart';
import 'package:royalmart/model/LoginModal.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'Form6.dart';

class SignInPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Material(
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SignInScreen(),
      ),
    );
  }
}

class SignInScreen extends StatefulWidget {
  @override
  _SignInScreenState createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  double? _height;
  double? _width;
  double? _pixelRatio;
  bool? _large, flag = false;
  bool? _medium;
  TextEditingController nameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  GlobalKey<FormState> _key = GlobalKey();

  void _showLongToast(String s) {
    Fluttertoast.showToast(
      msg: s,
      toastLength: Toast.LENGTH_LONG,
    );
  }

  Future _getEmployee() async {
    try {
      SharedPreferences pref = await SharedPreferences.getInstance();

      var map = new Map<String, dynamic>();
      map['shop_id'] = FoodAppConstant.Shop_id;
      map['mobile'] = nameController.text;
      map['password'] = passwordController.text;

      final response = await http.post(
          (Uri.parse(FoodAppConstant.base_url + 'api/login.php')),
          body: map);
      
      if (response.statusCode == 200) {
        log("mid" + response.body.toString());
        final jsonBody = json.decode(response.body);

        loginModal user = loginModal.fromJson(jsonBody);
        print(jsonBody.toString());
        if (user.message.toString() == "Login is Successful") {
          setState(() {
            flag = false;
          });
          _showLongToast(user.message ?? "");
          
          // Set values to AppConstants with null checks
          FoodAppConstant.email = jsonBody["email"]?.toString() ?? "";
          FoodAppConstant.name = jsonBody["name"]?.toString() ?? "";
          FoodAppConstant.Mobile = jsonBody["username"]?.toString() ?? "";
          FoodAppConstant.isLogin = true;
          FoodAppConstant.image = jsonBody["pp"]?.toString() ?? "";
          FoodAppConstant.address = jsonBody["address"]?.toString() ?? "";
          FoodAppConstant.city = jsonBody["city"]?.toString() ?? "";
          FoodAppConstant.user_id = jsonBody["user_id"]?.toString() ?? "";
          
          GroceryAppConstant.user_id = jsonBody["user_id"]?.toString() ?? "";
          GroceryAppConstant.isLogin = true;
          GroceryAppConstant.email = user.email ?? "";
          GroceryAppConstant.name = user.name ?? "";
          GroceryAppConstant.image = user.pp ?? "";
          GroceryAppConstant.mid = user.membershipid ?? "";

          // Save to SharedPreferences
          pref.setString("email", user.email ?? "");
          pref.setString("name", user.name ?? "");
          pref.setString("city", user.city ?? "");
          pref.setString("address", user.address ?? "");
          pref.setString("sex", user.sex ?? "");
          pref.setString("mobile", user.username ?? "");
          pref.setString("pin", user.pincode ?? "");
          pref.setString("user_id", user.user_id ?? "");
          pref.setString("pp", user.pp ?? "");
          pref.setBool("isLogin", true);
          
          pref.setString("mname", user.membershipname ?? "");
          pref.setString("mBonus", user.membershipjoinBonus ?? "");
          pref.setString("mJfee", user.membershipjoinFee ?? "");
          pref.setString("mDiscription", user.membershipdescription ?? "");
          pref.setString("mvalidity", user.membershipvalidity ?? "");
          pref.setString("mDjoinAmount", user.membershipdirectJoinAmnt ?? "");
          pref.setString("mDjoin", user.membershipdirectJoin ?? "");
          pref.setString("prime", user.prime ?? "");
          pref.setString("mID", user.membershipid ?? "");

          Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (context) => GroceryApp()),
              (route) => false);
        } else {
          _showLongToast(user.message ?? "Login failed");
          setState(() {
            flag = false;
          });
        }
      } else {
        setState(() {
          flag = false;
        });
        _showLongToast("Server error: ${response.statusCode}");
      }
    } catch (e) {
      log("Login Error: $e");
      setState(() {
        flag = false;
      });
      _showLongToast("Login error. Please try again.");
    }
  }

  void _skipLoginAndNavigateToHome() {
    Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => GroceryApp()),
        (route) => false);
  }

  @override
  Widget build(BuildContext context) {
    _height = MediaQuery.of(context).size.height;
    _width = MediaQuery.of(context).size.width;
    _pixelRatio = MediaQuery.of(context).devicePixelRatio;
    _large = ResponsiveWidget.isScreenLarge(_width!, _pixelRatio!);
    _medium = ResponsiveWidget.isScreenMedium(_width!, _pixelRatio!);

    return Material(
      child: Scaffold(
        body: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                FoodAppColors.tela.withOpacity(0.1),
                Colors.white,
                Colors.white,
              ],
            ),
          ),
          child: SafeArea(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: <Widget>[
                  SizedBox(height: _height! * 0.08),

                  // Logo Section with elegant design
                  Container(
                    width: 120,
                    height: 120,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(
                        colors: [
                          FoodAppColors.tela,
                          FoodAppColors.telamoredeep,
                        ],
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: FoodAppColors.tela.withOpacity(0.3),
                          blurRadius: 20,
                          spreadRadius: 5,
                          offset: Offset(0, 10),
                        ),
                      ],
                    ),
                    child: Icon(
                      Icons.face_retouching_natural,
                      size: 60,
                      color: Colors.white,
                    ),
                  ),

                  SizedBox(height: 30),

                  // App Title with elegant typography
                  Column(
                    children: [
                      ShaderMask(
                        shaderCallback: (bounds) => LinearGradient(
                          colors: [
                            FoodAppColors.tela,
                            FoodAppColors.telamoredeep
                          ],
                        ).createShader(bounds),
                        child: Text(
                          "Beauty Haven",
                          style: TextStyle(
                            fontSize: _large! ? 32 : (_medium! ? 28 : 24),
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                            letterSpacing: 1.5,
                          ),
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        "Discover Your Beauty",
                        style: TextStyle(
                          fontSize: _large! ? 16 : (_medium! ? 14 : 12),
                          color: FoodAppColors.darkGray,
                          fontWeight: FontWeight.w400,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: _height! * 0.06),

                  // Welcome Back Text
                  Text(
                    "Welcome Back!",
                    style: TextStyle(
                      fontSize: _large! ? 24 : (_medium! ? 20 : 18),
                      fontWeight: FontWeight.w600,
                      color: FoodAppColors.black,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    "Sign in to continue your beauty journey",
                    style: TextStyle(
                      fontSize: _large! ? 14 : (_medium! ? 12 : 10),
                      color: FoodAppColors.darkGray,
                    ),
                  ),

                  SizedBox(height: _height! * 0.04),

                  // Form Container with elegant styling
                  Container(
                    padding: EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: FoodAppColors.tela.withOpacity(0.1),
                          blurRadius: 20,
                          spreadRadius: 2,
                          offset: Offset(0, 5),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Mobile Number Field
                        _buildModernTextField(
                          controller: nameController,
                          label: "Mobile Number",
                          hint: "Enter 10 digit mobile number",
                          icon: Icons.phone_android_rounded,
                          keyboardType: TextInputType.phone,
                          maxLength: 10,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly
                          ],
                        ),

                        SizedBox(height: 20),

                        // Password Field
                        _buildModernTextField(
                          controller: passwordController,
                          label: "Password",
                          hint: "Enter your password",
                          icon: Icons.lock_outline_rounded,
                          obscureText: true,
                        ),

                        SizedBox(height: 16),

                        // Forgot Password
                        Align(
                          alignment: Alignment.centerRight,
                          child: GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => ForgetPass()),
                              );
                            },
                            child: Text(
                              "Forgot Password?",
                              style: TextStyle(
                                color: FoodAppColors.tela,
                                fontSize: _large! ? 14 : (_medium! ? 12 : 10),
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ),

                        SizedBox(height: 24),

                        // Sign In Button with gradient
                        Container(
                          width: double.infinity,
                          height: 50,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                FoodAppColors.tela,
                                FoodAppColors.telamoredeep
                              ],
                            ),
                            borderRadius: BorderRadius.circular(25),
                            boxShadow: [
                              BoxShadow(
                                color: FoodAppColors.tela.withOpacity(0.3),
                                blurRadius: 10,
                                spreadRadius: 1,
                                offset: Offset(0, 4),
                              ),
                            ],
                          ),
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.transparent,
                              shadowColor: Colors.transparent,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(25),
                              ),
                            ),
                            onPressed: flag!
                                ? null
                                : () {
                                    if (nameController.text.length != 10) {
                                      _showLongToast(
                                          "Please enter a valid Mobile Number");
                                    } else if (passwordController.text.length <
                                        5) {
                                      _showLongToast(
                                          "Password should contain at least 5 letters");
                                    } else {
                                      setState(() {
                                        flag = true;
                                      });
                                      _getEmployee();
                                    }
                                  },
                            child: flag!
                                ? SizedBox(
                                    height: 20,
                                    width: 20,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      valueColor: AlwaysStoppedAnimation<Color>(
                                          Colors.white),
                                    ),
                                  )
                                : Text(
                                    "Sign In",
                                    style: TextStyle(
                                      fontSize:
                                          _large! ? 16 : (_medium! ? 14 : 12),
                                      fontWeight: FontWeight.w600,
                                      color: Colors.white,
                                      letterSpacing: 0.5,
                                    ),
                                  ),
                          ),
                        ),

                        SizedBox(height: 16),

                        // Skip Button with elegant outline
                        Container(
                          width: double.infinity,
                          height: 50,
                          child: OutlinedButton(
                            style: OutlinedButton.styleFrom(
                              foregroundColor: FoodAppColors.tela,
                              side: BorderSide(
                                color: FoodAppColors.tela.withOpacity(0.3),
                                width: 1,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(25),
                              ),
                            ),
                            onPressed: () {
                              _skipLoginAndNavigateToHome();
                            },
                            child: Text(
                              "Browse as Guest",
                              style: TextStyle(
                                fontSize: _large! ? 16 : (_medium! ? 14 : 12),
                                fontWeight: FontWeight.w500,
                                letterSpacing: 0.5,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: _height! * 0.04),

                  // Register Link with beautiful styling
                  Container(
                    padding: EdgeInsets.symmetric(vertical: 16),
                    child: GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => Form6()),
                        );
                      },
                      child: RichText(
                        text: TextSpan(
                          text: "New to Beauty Haven? ",
                          style: TextStyle(
                            color: FoodAppColors.darkGray,
                            fontSize: _large! ? 14 : (_medium! ? 12 : 10),
                          ),
                          children: [
                            TextSpan(
                              text: "Create Account",
                              style: TextStyle(
                                color: FoodAppColors.tela,
                                fontWeight: FontWeight.w600,
                                decoration: TextDecoration.underline,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  // Helper method to build modern text fields
  Widget _buildModernTextField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
    bool obscureText = false,
    TextInputType keyboardType = TextInputType.text,
    int? maxLength,
    List<TextInputFormatter>? inputFormatters,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: _large! ? 14 : (_medium! ? 12 : 10),
            fontWeight: FontWeight.w600,
            color: FoodAppColors.black,
            letterSpacing: 0.3,
          ),
        ),
        SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: FoodAppColors.lightGray.withOpacity(0.3),
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: FoodAppColors.tela.withOpacity(0.05),
                blurRadius: 8,
                spreadRadius: 1,
                offset: Offset(0, 2),
              ),
            ],
          ),
          child: TextFormField(
            controller: controller,
            obscureText: obscureText,
            keyboardType: keyboardType,
            maxLength: maxLength,
            inputFormatters: inputFormatters,
            style: TextStyle(
              fontSize: _large! ? 16 : (_medium! ? 14 : 12),
              color: FoodAppColors.black,
            ),
            decoration: InputDecoration(
              prefixIcon: Icon(
                icon,
                color: FoodAppColors.tela,
                size: _large! ? 22 : (_medium! ? 20 : 18),
              ),
              hintText: hint,
              hintStyle: TextStyle(
                color: FoodAppColors.lightGray,
                fontSize: _large! ? 14 : (_medium! ? 12 : 10),
              ),
              border: InputBorder.none,
              contentPadding:
                  EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              counterText: "",
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(
                  color: FoodAppColors.tela,
                  width: 2,
                ),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
