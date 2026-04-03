import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:royalmart/Auth/Form6.dart';
import 'package:royalmart/Auth/widgets/custom_shape.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:http/http.dart' as http;
import 'package:royalmart/Auth/signin.dart';
import 'package:royalmart/Auth/widgets/customappbar.dart';
import 'package:royalmart/Auth/widgets/responsive_ui.dart';
import 'package:royalmart/Auth/widgets/textformfield.dart';
import 'package:royalmart/General/AppConstant.dart';
import 'package:royalmart/model/RegisterModel.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ForgetPass extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Material(
      child: Scaffold(
        body: ForgetPassword(),
      ),
    );
  }
}

class ForgetPassword extends StatefulWidget {
  @override
  _SignInScreenState createState() => _SignInScreenState();
}

class _SignInScreenState extends State<ForgetPassword> {
  double? _height;
  double? _width;
  double? _pixelRatio;
  bool? _large;
  bool? _medium;
  TextEditingController nameController = TextEditingController();
//  TextEditingController passwordController = TextEditingController();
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
    final response =
        await http.post(Uri.parse(FoodAppConstant.base_url + 'api/forgot.php'), body: map);
    if (response.statusCode == 200) {
      final jsonBody = json.decode(response.body);
      User user = User.fromJson(jsonDecode(response.body));
      print(jsonBody.toString());
      Navigator.push(
          context, MaterialPageRoute(builder: (context) => SignInPage()));
      if (user.message.toString() == "Password has been sent to your email") {
//
        _showLongToast(user.message);
        Navigator.of(context).pop();
        Navigator.push(
            context, MaterialPageRoute(builder: (context) => SignInPage()));
      } else {
        _showLongToast(user.message);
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
      child: Container(
        height: _height!,
        width: _width,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              FoodAppColors.white,
              FoodAppColors.tela.withOpacity(0.05),
              FoodAppColors.white,
            ],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: <Widget>[
                SizedBox(height: 60),
                
                // Back button
                Row(
                  children: [
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: Icon(
                        Icons.arrow_back_ios,
                        color: FoodAppColors.tela,
                        size: 24,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 20),
                
                // Forgot Password Icon
                Container(
                  height: 120,
                  width: 120,
                  decoration: BoxDecoration(
                    color: FoodAppColors.tela.withOpacity(0.1),
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: FoodAppColors.tela.withOpacity(0.1),
                        blurRadius: 20,
                        spreadRadius: 5,
                      ),
                    ],
                  ),
                  child: Icon(
                    Icons.lock_reset_outlined,
                    size: 60,
                    color: FoodAppColors.tela,
                  ),
                ),
                SizedBox(height: 40),
                
                // Title Text
                Text(
                  "Forgot Password?",
                  style: TextStyle(
                    fontSize: _large! ? 32 : (_medium! ? 28 : 24),
                    fontWeight: FontWeight.bold,
                    color: FoodAppColors.tela,
                  ),
                ),
                SizedBox(height: 16),
                Text(
                  "Don't worry! It happens. Please enter your mobile number and we'll send you a new password.",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: _large! ? 16 : (_medium! ? 14 : 12),
                    color: FoodAppColors.darkGray,
                    height: 1.4,
                  ),
                ),
                SizedBox(height: 50),
                
                // Form Section
                Container(
                  padding: EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: FoodAppColors.white,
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
                  child: Form(
                    key: _key,
                    child: Column(
                      children: [
                        // Mobile Number Field
                        modernTextField(
                          controller: nameController,
                          label: "Mobile Number",
                          icon: Icons.phone_android,
                          keyboardType: TextInputType.phone,
                        ),
                        SizedBox(height: 30),
                        
                        // Reset Password Button
                        modernButton(
                          text: "SEND NEW PASSWORD",
                          onPressed: () {
                            if (nameController.text.length != 10) {
                              _showLongToast("Please enter a valid Mobile Number");
                            } else {
                              _getEmployee();
                            }
                          },
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 40),
                
                // Back to Sign In Section
                Container(
                  padding: EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: FoodAppColors.tela.withOpacity(0.05),
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(
                      color: FoodAppColors.tela.withOpacity(0.1),
                      width: 1,
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.arrow_back,
                        color: FoodAppColors.tela,
                        size: 20,
                      ),
                      SizedBox(width: 8),
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => SignInPage()),
                          );
                        },
                        child: Text(
                          "Back to Sign In",
                          style: TextStyle(
                            color: FoodAppColors.tela,
                            fontSize: _large! ? 16 : (_medium! ? 14 : 12),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget modernTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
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
  }) {
    return Container(
      width: double.infinity,
      height: 50,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: FoodAppColors.tela,
          foregroundColor: FoodAppColors.white,
          elevation: 8,
          shadowColor: FoodAppColors.tela.withOpacity(0.3),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(25),
          ),
        ),
        onPressed: onPressed,
        child: Text(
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
                  : (_medium! ? _height !/ 3.75 : _height !/ 3.5),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [FoodAppColors.boxColor1, FoodAppColors.boxColor2],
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
                  colors: [FoodAppColors.boxColor1, FoodAppColors.boxColor2],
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
                  ? _height! / 30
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
            "Change your password!",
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
//            passwordTextFormField(),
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

//  Widget passwordTextFormField() {
//    return CustomTextField(
//      keyboardType: TextInputType.emailAddress,
//      textEditingController: passwordController,
//      icon: Icons.lock,
//      obscureText: true,
//      hint: "Password",
//    );
//  }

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
              print("Routing");
            },
            child: Text(
              "Recover",
              style: TextStyle(
                  fontWeight: FontWeight.w600, color: FoodAppColors.boxColor1),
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
             textStyle:TextStyle(color:Colors.white, ) ,
      padding: EdgeInsets.all(0.0),
      ),
      onPressed: () {
        if (nameController.text.length != 10) {
          _showLongToast("Please enter the valied No.");
        }
//        else if(passwordController.text.length <3) {
//          _showLongToast("Password should be 5 latter");
//        }
        else {
          _getEmployee();
        }

//          print("Routing to your account");
//          Scaffold
//              .of(context)
//              .showSnackBar(SnackBar(content: Text('Login Successful')));
      },
     
      child: Container(
        alignment: Alignment.center,
        width: _large! ? _width! / 4 : (_medium! ? _width! / 3.75 : _width! / 3.5),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.all(Radius.circular(20.0)),
          gradient: LinearGradient(
            colors: <Color>[FoodAppColors.boxColor1, FoodAppColors.boxColor2],
          ),
        ),
        padding: const EdgeInsets.all(12.0),
        child: Text('Submit',
            style: TextStyle(fontSize: _large! ? 14 : (_medium! ? 12 : 10))),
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
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => Form6()),
              );
            },
            child: Text(
              "Sign up",
              style: TextStyle(
                  fontWeight: FontWeight.w800,
                  color: FoodAppColors.boxColor1,
                  fontSize: _large! ? 19 : (_medium! ? 17 : 15)),
            ),
          )
        ],
      ),
    );
  }
}
