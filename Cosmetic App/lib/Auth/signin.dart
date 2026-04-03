import 'dart:convert';
import 'dart:developer';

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
import 'package:royalmart/General/Home.dart';
import 'package:royalmart/grocery/General/AppConstant.dart';
import 'package:royalmart/grocery/General/Home.dart';
import 'package:royalmart/model/LoginModal.dart';
import 'package:royalmart/screen/home_page.dart';
import 'package:royalmart/screen/vendor_categories.dart';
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

      loginModal user = loginModal.fromJson(jsonDecode(response.body));
      print(jsonBody.toString());
      if (user.message.toString() == "Login is Successful") {
        setState(() {
          flag = false;
        });
        _showLongToast(user.message ?? "");
        FoodAppConstant.email = jsonBody["email"];
        FoodAppConstant.name = jsonBody["name"];
        FoodAppConstant.Mobile = jsonBody["username"];
        FoodAppConstant.isLogin = true;
        FoodAppConstant.image = jsonBody["pp"];
        FoodAppConstant.address = jsonBody["address"];
        FoodAppConstant.city = jsonBody["city"];
        GroceryAppConstant.user_id = jsonBody["user_id"];
        pref.setString("email", user.email ?? "");
        pref.setString("name", user.name ?? "");
        pref.setString("city", user.city ?? "");
        pref.setString("address", user.address ?? "");
        pref.setString("sex", user.sex ?? "");
        pref.setString("mobile", user.username ?? "");
        pref.setString("pin", user.pincode ?? "");
        pref.setString("user_id", user.user_id ?? "");
        pref.setString("pp", user.pp ?? "");
        FoodAppConstant.mobile = nameController.text;
        FoodAppConstant.address = user.address ?? "";
        pref.setBool("isLogin", true);
        ////////-----------------------------////
        ///
        ///
        ///
        pref.setString("mname", user.membershipname ?? "");
        pref.setString("mBonus", user.membershipjoinBonus ?? "");
        pref.setString("mJfee", user.membershipjoinFee ?? "");
        pref.setString("mDiscription", user.membershipdescription ?? "");
        pref.setString("mvalidity", user.membershipvalidity ?? "");
        pref.setString("mDjoinAmount", user.membershipdirectJoinAmnt ?? "");
        pref.setString("mDjoin", user.membershipdirectJoin ?? "");
        pref.setString("prime", user.prime ?? "");
        pref.setString("mID", user.membershipid ?? "");

        ///////////////////
        ///
        ///
        ///
        ///
        print(user.user_id);
        GroceryAppConstant.isLogin = true;
        GroceryAppConstant.email = user.email ?? "";
        GroceryAppConstant.name = user.name ?? "";
        GroceryAppConstant.user_id = user.user_id ?? "";
        GroceryAppConstant.image = user.pp ?? "";
        GroceryAppConstant.mid = user.membershipid ?? "";

        // pref.setString("pp", user.username);

//        pref.setString("mobile",phoneController.text);

        Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(builder: (context) => GroceryApp()),
            (route) => false);
      } else {
        _showLongToast(user.message ?? "");
        setState(() {
          flag = false;
        });
      }
    } else
      throw Exception("Unable to get Employee list");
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
                          hint: "Enter your mobile number",
                          icon: Icons.phone_android_rounded,
                          keyboardType: TextInputType.phone,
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

  Widget modernTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    bool obscureText = false,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: FoodAppColors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: FoodAppColors.lightGray.withOpacity(0.3),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: FoodAppColors.tela.withOpacity(0.05),
            blurRadius: 10,
            spreadRadius: 1,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: TextFormField(
        controller: controller,
        obscureText: obscureText,
        keyboardType: keyboardType,
        style: TextStyle(
          fontSize: _large! ? 16 : (_medium! ? 14 : 12),
          color: FoodAppColors.black,
        ),
        decoration: InputDecoration(
          labelText: label,
          labelStyle: TextStyle(
            color: FoodAppColors.darkGray,
            fontSize: _large! ? 14 : (_medium! ? 12 : 10),
          ),
          prefixIcon: Icon(
            icon,
            color: FoodAppColors.tela,
            size: _large! ? 24 : (_medium! ? 22 : 20),
          ),
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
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
    );
  }

  Widget modernButton({
    required String text,
    required VoidCallback onPressed,
    bool isLoading = false,
    bool isPrimary = true,
  }) {
    return Container(
      width: double.infinity,
      height: 50,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: isPrimary ? FoodAppColors.tela : FoodAppColors.white,
          foregroundColor: isPrimary ? FoodAppColors.white : FoodAppColors.tela,
          elevation: isPrimary ? 8 : 2,
          shadowColor: FoodAppColors.tela.withOpacity(0.3),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(25),
            side: isPrimary
                ? BorderSide.none
                : BorderSide(
                    color: FoodAppColors.tela,
                    width: 2,
                  ),
          ),
        ),
        onPressed: isLoading ? null : onPressed,
        child: isLoading
            ? SizedBox(
                height: 20,
                width: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation<Color>(
                    isPrimary ? FoodAppColors.white : FoodAppColors.tela,
                  ),
                ),
              )
            : Text(
                text,
                style: TextStyle(
                  fontSize: _large! ? 16 : (_medium! ? 14 : 12),
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1,
                ),
              ),
      ),
    );
  }

  Widget modernOutlineButton({
    required String text,
    required VoidCallback onPressed,
  }) {
    return Container(
      width: double.infinity,
      height: 50,
      child: OutlinedButton(
        style: OutlinedButton.styleFrom(
          foregroundColor: FoodAppColors.tela,
          side: BorderSide(
            color: FoodAppColors.tela,
            width: 2,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(25),
          ),
        ),
        onPressed: onPressed,
        child: Text(
          text,
          style: TextStyle(
            fontSize: _large! ? 16 : (_medium! ? 14 : 12),
            fontWeight: FontWeight.w600,
            letterSpacing: 1,
          ),
        ),
      ),
    );
  }

  Widget clipShape() {
    //double height = MediaQuery.of(context).size.height;
    return Stack(
      children: <Widget>[
        Opacity(
          opacity: 0.75,
          child: ClipPath(
            clipper: CustomShapeClipper(),
            child: Container(
              height: _large!
                  ? _height! / 4
                  : (_medium! ? _height! / 3.75 : _height! / 3.5),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [FoodAppColors.tela, FoodAppColors.tela],
                ),
              ),
            ),
          ),
        ),
        Opacity(
          opacity: 0.5,
          child: ClipPath(
            clipper: CustomShapeClipper2(),
            child: Container(
              height: _large!
                  ? _height! / 4.5
                  : (_medium! ? _height! / 4.25 : _height! / 4),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [FoodAppColors.tela, FoodAppColors.tela],
                ),
              ),
            ),
          ),
        ),
        Container(
          // color: Colors.grey,
          alignment: Alignment.bottomCenter,
          margin: EdgeInsets.only(
              top: _large!
                  ? _height! / 35
                  : (_medium! ? _height! / 10 : _height! / 20)),
          child: Image.asset(
            'assets/images/logo.png',
            height: 120,
            width: MediaQuery.of(context).size.width,
          ),
        ),
      ],
    );
  }

  Widget welcomeTextRow() {
    return Container(
      margin: EdgeInsets.only(left: _width! / 20, top: _height! / 100),
      child: Row(
        children: <Widget>[
          Text(
            "Welcome",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: _large! ? 60 : (_medium! ? 50 : 40),
            ),
          ),
        ],
      ),
    );
  }

  Widget signInTextRow() {
    return Container(
      margin: EdgeInsets.only(left: _width! / 15.0),
      child: Row(
        children: <Widget>[
          Text(
            "Sign in to your account",
            style: TextStyle(
              fontWeight: FontWeight.w200,
              fontSize: _large! ? 20 : (_medium! ? 17.5 : 15),
            ),
          ),
        ],
      ),
    );
  }

  Widget form() {
    return Container(
      margin: EdgeInsets.only(
          left: _width! / 12.0, right: _width! / 12.0, top: _height! / 15.0),
      child: Form(
        key: _key,
        child: Column(
          children: <Widget>[
            emailTextFormField(),
            SizedBox(height: _height! / 40.0),
            passwordTextFormField(),
            flag! ? circularIndi() : Row(),
          ],
        ),
      ),
    );
  }

  Widget emailTextFormField() {
    return CustomTextField(
      obscureText: false,
      keyboardType: TextInputType.number,
      textEditingController: nameController,
      icon: Icons.phone_android,
      hint: "Mobile Number",
    );
  }

  // @override
  // void initState() {
  //   _passwordVisible = false;
  // }
  Widget passwordTextFormField() {
    return CustomTextField(
      keyboardType: TextInputType.emailAddress,
      textEditingController: passwordController,
      hint: "Password",
      icon: Icons.lock_outline_rounded,
      obscureText: true,
    );
  }

  Widget forgetPassTextRow() {
    return Container(
      margin: EdgeInsets.only(top: _height! / 40.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          Text(
            "Forgot your password?",
            style: TextStyle(
                fontWeight: FontWeight.w400,
                fontSize: _large! ? 14 : (_medium! ? 12 : 10)),
          ),
          SizedBox(
            width: 5,
          ),
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => ForgetPass()),
              );
              print("Routing");
            },
            child: Text(
              "Recover",
              style: TextStyle(
                  fontWeight: FontWeight.w600, color: FoodAppColors.tela),
            ),
          )
        ],
      ),
    );
  }

  Widget button() {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        elevation: 0,
        shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(30.0)),
        textStyle: TextStyle(
          color: Colors.white,
        ),
        padding: EdgeInsets.all(0.0),
      ),
      onPressed: () {
        // Navigator.push(context, MaterialPageRoute(builder: (context) => MyApp1()),);

        if (nameController.text.length != 10) {
          _showLongToast("Please enter a valid Mobile Number");
        } else if (passwordController.text.length < 5) {
          _showLongToast("Password should contain at least 5 letter");
        } else {
          setState(() {
            flag = true;
          });
          _getEmployee();
        }

//          print("Routing to your account");
//          Scaffold
//              .of(context)
//              .showSnackBar(SnackBar(content: Text('Login Successful')));
      },
      child: Container(
        alignment: Alignment.center,
        width:
            _large! ? _width! / 4 : (_medium! ? _width! / 3.75 : _width! / 3.5),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.all(Radius.circular(20.0)),
          gradient: LinearGradient(
            colors: <Color>[FoodAppColors.boxColor1, FoodAppColors.tela],
          ),
        ),
        padding: const EdgeInsets.all(12.0),
        child: Text('SIGN IN',
            style: TextStyle(
                fontSize: _large! ? 15 : (_medium! ? 12 : 10),
                color: FoodAppColors.white)),
      ),
    );
  }

  Widget skipLoginButton() {
    return OutlinedButton(
      style: OutlinedButton.styleFrom(
        side: BorderSide(color: FoodAppColors.tela, width: 2),
        shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(30.0)),
        padding: EdgeInsets.all(0.0),
      ),
      onPressed: () {
        // Navigate to home screen without login
        _skipLoginAndNavigateToHome();
      },
      child: Container(
        alignment: Alignment.center,
        width:
            _large! ? _width! / 4 : (_medium! ? _width! / 3.75 : _width! / 3.5),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.all(Radius.circular(20.0)),
          color: Colors.transparent,
        ),
        padding: const EdgeInsets.all(12.0),
        child: Text(
          'SKIP LOGIN',
          style: TextStyle(
            fontSize: _large! ? 15 : (_medium! ? 12 : 10),
            color: FoodAppColors.tela,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  Future<void> _skipLoginAndNavigateToHome() async {
    // Set guest mode preferences
    SharedPreferences pref = await SharedPreferences.getInstance();

    // Set guest/skip login mode
    pref.setBool("isLogin", false);
    pref.setBool("isGuestMode", true);

    // Set minimal guest data
    pref.setString("name", "Guest User");
    pref.setString("email", "");
    pref.setString("user_id", "guest");
    pref.setString("image", "");

    // Update global constants for guest mode
    GroceryAppConstant.isLogin = false;
    GroceryAppConstant.email = "";
    GroceryAppConstant.name = "Guest User";
    GroceryAppConstant.user_id = "guest";
    GroceryAppConstant.image = "";

    // Navigate to home screen
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => GroceryApp()),
      (route) => false,
    );
  }

  Widget signUpButton() {
    return MaterialButton(
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30.0)),
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => Form6()),
        );
      },

//          print("Routing to your account");
//          Scaffold
//              .of(context)
//              .showSnackBar(SnackBar(content: Text('Login Successful')));
      textColor: Colors.white,
      padding: EdgeInsets.all(0.0),
      child: Container(
        alignment: Alignment.center,
        width:
            _large! ? _width! / 1 : (_medium! ? _width! / 1.75 : _width! / 1.5),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.all(Radius.circular(20.0)),
          gradient: LinearGradient(
            colors: <Color>[
              FoodAppColors.tela,
              FoodAppColors.tela,
            ],
          ),
        ),
        padding: const EdgeInsets.all(12.0),
        child: Text('REGISTER',
            style: TextStyle(fontSize: _large! ? 15 : (_medium! ? 12 : 10))),
      ),
    );
  }

  Widget signUpTextRow() {
    return Container(
      margin: EdgeInsets.only(top: _height! / 120.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          Text(
            "Don't have an account?",
            style: TextStyle(
                fontWeight: FontWeight.w400,
                fontSize: _large! ? 14 : (_medium! ? 12 : 10)),
          ),
          SizedBox(
            width: 5,
          ),
          GestureDetector(
            onTap: () {
              // Navigator.push(context, MaterialPageRoute(builder: (context) => Register()),);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => Form6()),
              );
            },
            child: Text(
              "Sign up",
              style: TextStyle(
                  fontWeight: FontWeight.w800,
                  color: FoodAppColors.tela1,
                  fontSize: _large! ? 19 : (_medium! ? 17 : 15)),
            ),
          )
        ],
      ),
    );
  }

  Widget circularIndi() {
    return Align(
      alignment: Alignment.center,
      child: Center(
        child: CircularProgressIndicator(),
      ),
    );
  }
}
