import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:http/http.dart' as http;

// import 'package:country_code_picker/country_code.dart';
import 'package:country_code_picker/country_code_picker.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:royalmart/Auth/signup.dart';
import 'package:royalmart/Auth/widgets/custom_shape.dart';
import 'package:royalmart/Auth/widgets/responsive_ui.dart';
import 'package:royalmart/General/AppConstant.dart';
import 'package:royalmart/model/RegisterModel.dart';

import 'package:shared_preferences/shared_preferences.dart';

class Form6 extends StatefulWidget {
  @override
  _Form6State createState() => _Form6State();
}

class _Form6State extends State<Form6> {
  final updatephoneControler = TextEditingController();

  String result = " ";
  void _onCountryChange(CountryCode countryCode) {
//    this.phoneNumber =  countryCode.toString();
    print("New Country selected: " + countryCode.toString());
  }

  String photo = "", currentText = "";
  bool flag = true;
  bool flag1 = false;
  @override
  void dispose() {
    updatephoneControler.dispose();
    // TODO: implement dispose
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    _height = MediaQuery.of(context).size.height;
    _width = MediaQuery.of(context).size.width;
    _pixelRatio = MediaQuery.of(context).devicePixelRatio;
    _large = ResponsiveWidget.isScreenLarge(_width!, _pixelRatio!);
    _medium = ResponsiveWidget.isScreenMedium(_width!, _pixelRatio!);

    return Material(
      child: flag
          ? Scaffold(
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
                      children: [
                        SizedBox(height: _height! * 0.05),

                        // Back Button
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

                        // Logo Section with elegant design
                        Container(
                          width: 100,
                          height: 100,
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
                            size: 50,
                            color: Colors.white,
                          ),
                        ),

                        SizedBox(height: 24),

                        // Create Account Title
                        ShaderMask(
                          shaderCallback: (bounds) => LinearGradient(
                            colors: [FoodAppColors.tela, FoodAppColors.telamoredeep],
                          ).createShader(bounds),
                          child: Text(
                            "Create Account",
                            style: TextStyle(
                              fontSize: _large! ? 28 : (_medium! ? 24 : 20),
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                              letterSpacing: 1,
                            ),
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          "Join us for a beautiful experience",
                          style: TextStyle(
                            fontSize: _large! ? 14 : (_medium! ? 12 : 10),
                            color: FoodAppColors.darkGray,
                            fontWeight: FontWeight.w400,
                          ),
                        ),

                        SizedBox(height: _height! * 0.04),

                        // Form Container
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
                              // Phone Number Field
                              Text(
                                "Mobile Number",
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
                                child: Row(
                                  children: [
                                    Container(
                                      width: 85,
                                      child: CountryCodePicker(
                                        onChanged: _onCountryChange,
                                        initialSelection: 'IN',
                                        favorite: ['+91', 'IN'],
                                        showCountryOnly: false,
                                        showOnlyCountryWhenClosed: false,
                                        alignLeft: false,
                                        padding: EdgeInsets.only(left: 8),
                                        textStyle: TextStyle(
                                          fontSize: _large! ? 14 : (_medium! ? 12 : 10),
                                          color: FoodAppColors.tela,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ),
                                    Container(
                                      height: 30,
                                      width: 1,
                                      color: FoodAppColors.lightGray.withOpacity(0.3),
                                    ),
                                    Expanded(
                                      child: TextFormField(
                                        controller: updatephoneControler,
                                        keyboardType: TextInputType.phone,
                                        maxLength: 10,
                                        onChanged: (String str) {
                                          setState(() {
                                            result = str;
                                          });
                                        },
                                        style: TextStyle(
                                          fontSize: _large! ? 16 : (_medium! ? 14 : 12),
                                          color: FoodAppColors.black,
                                        ),
                                        decoration: InputDecoration(
                                          border: InputBorder.none,
                                          counterText: "",
                                          contentPadding: EdgeInsets.symmetric(
                                              horizontal: 16, vertical: 16),
                                          hintText: "Enter mobile number",
                                          hintStyle: TextStyle(
                                            color: FoodAppColors.lightGray,
                                            fontSize: _large! ? 14 : (_medium! ? 12 : 10),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              SizedBox(height: 24),

                              // Sign Up Button with gradient
                              Container(
                                width: double.infinity,
                                height: 50,
                                decoration: BoxDecoration(
                                  gradient: result.length == 10
                                      ? LinearGradient(
                                          colors: [
                                            FoodAppColors.tela,
                                            FoodAppColors.telamoredeep
                                          ],
                                        )
                                      : null,
                                  color: result.length == 10
                                      ? null
                                      : FoodAppColors.lightGray.withOpacity(0.3),
                                  borderRadius: BorderRadius.circular(25),
                                  boxShadow: result.length == 10
                                      ? [
                                          BoxShadow(
                                            color: FoodAppColors.tela.withOpacity(0.3),
                                            blurRadius: 10,
                                            spreadRadius: 1,
                                            offset: Offset(0, 4),
                                          ),
                                        ]
                                      : null,
                                ),
                                child: ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.transparent,
                                    shadowColor: Colors.transparent,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(25),
                                    ),
                                  ),
                                  onPressed: result.length == 10
                                      ? () async {
                                          SharedPreferences sharedPreferences =
                                              await SharedPreferences.getInstance();
                                          sharedPreferences.setString(
                                              "mobile", updatephoneControler.text);
                                          _getEmployee();
                                        }
                                      : null,
                                  child: Text(
                                    "Continue",
                                    style: TextStyle(
                                      fontSize: _large! ? 16 : (_medium! ? 14 : 12),
                                      fontWeight: FontWeight.w600,
                                      color: result.length == 10
                                          ? Colors.white
                                          : FoodAppColors.darkGray,
                                      letterSpacing: 0.5,
                                    ),
                                  ),
                                ),
                              ),

                              SizedBox(height: 20),

                              // Terms and Privacy
                              Padding(
                                padding: EdgeInsets.symmetric(horizontal: 8),
                                child: RichText(
                                  textAlign: TextAlign.center,
                                  text: TextSpan(
                                    text: "By continuing, you agree to our ",
                                    style: TextStyle(
                                      color: FoodAppColors.darkGray,
                                      fontSize: _large! ? 12 : (_medium! ? 10 : 9),
                                    ),
                                    children: [
                                      TextSpan(
                                        text: "Terms & Privacy Policy",
                                        style: TextStyle(
                                          color: FoodAppColors.tela,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                        SizedBox(height: _height! * 0.03),

                        // Divider with OR
                        Row(
                          children: [
                            Expanded(
                              child: Divider(
                                color: FoodAppColors.lightGray.withOpacity(0.5),
                                thickness: 1,
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 16),
                              child: Text(
                                "OR",
                                style: TextStyle(
                                  color: FoodAppColors.darkGray,
                                  fontSize: _large! ? 14 : (_medium! ? 12 : 10),
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                            Expanded(
                              child: Divider(
                                color: FoodAppColors.lightGray.withOpacity(0.5),
                                thickness: 1,
                              ),
                            ),
                          ],
                        ),

                        SizedBox(height: _height! * 0.03),

                        // Social Login Buttons (Optional - can be added later)
                        // Already have an account section
                        Container(
                          padding: EdgeInsets.symmetric(vertical: 16),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                "Already have an account? ",
                                style: TextStyle(
                                  color: FoodAppColors.darkGray,
                                  fontSize: _large! ? 14 : (_medium! ? 12 : 10),
                                ),
                              ),
                              GestureDetector(
                                onTap: () => Navigator.pop(context),
                                child: Text(
                                  "Sign In",
                                  style: TextStyle(
                                    color: FoodAppColors.tela,
                                    fontSize: _large! ? 14 : (_medium! ? 12 : 10),
                                    fontWeight: FontWeight.w600,
                                    decoration: TextDecoration.underline,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                        SizedBox(height: 30),
                      ],
                    ),
                  ),
                ),
              ),
            )
          : Scaffold(
              backgroundColor: Colors.white,
              body: SafeArea(
                child: SingleChildScrollView(
                  padding: EdgeInsets.symmetric(horizontal: 32),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      SizedBox(height: _height! * 0.15),

                      // GROCERY MART Title
                      Column(
                        children: [
                          Text(
                            "GROCERY",
                            style: TextStyle(
                              fontSize: _large! ? 36 : (_medium! ? 32 : 28),
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF2E8B57), // Green color
                              letterSpacing: 2,
                            ),
                          ),
                          Text(
                            "MART",
                            style: TextStyle(
                              fontSize: _large! ? 36 : (_medium! ? 32 : 28),
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF2E8B57), // Green color
                              letterSpacing: 2,
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: _height! * 0.08),

                      // Verify Phone Text
                      Text(
                        "Verify Phone",
                        style: TextStyle(
                          fontSize: _large! ? 24 : (_medium! ? 22 : 20),
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF2C3E50), // Dark gray
                        ),
                      ),

                      SizedBox(height: 20),

                      // Enter code message
                      Text(
                        "Enter the code sent to ${updatephoneControler.text}",
                        style: TextStyle(
                          fontSize: _large! ? 16 : (_medium! ? 14 : 12),
                          color: Color(0xFF95A5A6),
                        ),
                        textAlign: TextAlign.center,
                      ),

                      SizedBox(height: 40),

                      // OTP Input Field
                      Container(
                        width: 260,
                        child: PinCodeTextField(
                          length: 5,
                          appContext: context,
                          onChanged: (String pin) {
                            setState(() {
                              currentText = pin;
                            });
                          },
                          pinTheme: PinTheme(
                            shape: PinCodeFieldShape.box,
                            borderRadius: BorderRadius.circular(8),
                            fieldHeight: 50,
                            fieldWidth: 45,
                            activeFillColor: Color(0xFFF5F5F5),
                            inactiveFillColor: Color(0xFFF5F5F5),
                            selectedFillColor: Color(0xFFF5F5F5),
                            activeColor: Color(0xFF2E8B57),
                            inactiveColor: Color(0xFFE0E0E0),
                            selectedColor: Color(0xFF2E8B57),
                          ),
                          enableActiveFill: true,
                          textStyle: TextStyle(
                            fontSize: _large! ? 18 : (_medium! ? 16 : 14),
                            color: Color(0xFF2C3E50),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),

                      SizedBox(height: 30),

                      // Resend Code
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Didn't receive the code? ",
                            style: TextStyle(
                              color: Color(0xFF95A5A6),
                              fontSize: _large! ? 14 : (_medium! ? 12 : 10),
                            ),
                          ),
                          GestureDetector(
                            onTap: () {
                              setState(() {
                                flag = true;
                                result = "1234567890";
                              });
                            },
                            child: Text(
                              "RESEND",
                              style: TextStyle(
                                color: Color(0xFF2E8B57),
                                fontSize: _large! ? 14 : (_medium! ? 12 : 10),
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: 40),

                      // Verify Button
                      Container(
                        width: double.infinity,
                        height: 50,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: currentText.length == 5
                                ? Color(0xFF2E8B57)
                                : Color(0xFFE0E0E0),
                            foregroundColor: Colors.white,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(25),
                            ),
                          ),
                          onPressed: currentText.length == 5
                              ? () {
                                  _getEmployeeotp();
                                }
                              : null,
                          child: flag1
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
                                  "VERIFY",
                                  style: TextStyle(
                                    fontSize:
                                        _large! ? 16 : (_medium! ? 14 : 12),
                                    fontWeight: FontWeight.w600,
                                    color: currentText.length == 5
                                        ? Colors.white
                                        : Color(0xFF95A5A6),
                                  ),
                                ),
                        ),
                      ),

                      SizedBox(height: 30),
                    ],
                  ),
                ),
              ),
            ),
    );
  }

  Future _getEmployee() async {
    print(updatephoneControler.text);
    var map = new Map<String, dynamic>();
    map['shop_id'] = FoodAppConstant.Shop_id;
    map['name'] = " ";
    map['mobile'] = updatephoneControler.text;
    final response = await http
        .post(Uri.parse(FoodAppConstant.base_url + 'api/step1.php'), body: map);
    if (response.statusCode == 200) {
      final jsonBody = json.decode(response.body);
      print(jsonBody.toString());
      User user = User.fromJson(jsonDecode(response.body));
      if (user.message.toString() == "OTP Sent Successfully") {
        showLongToast(user.message);
        setState(() {
          flag = false;
        });
      } else {
        showLongToast(user.message);
        print(user.message);
      }
    } else
      throw Exception("Unable to get Employee list");
  }

  Future _getEmployeeotp() async {
    print(currentText);
    var map = new Map<String, dynamic>();
    map['shop_id'] = FoodAppConstant.Shop_id;
    map['otp'] = currentText;
    map['mobile'] = updatephoneControler.text;
    final response = await http
        .post(Uri.parse(FoodAppConstant.base_url + 'api/step2.php'), body: map);
    if (response.statusCode == 200) {
      final jsonBody = json.decode(response.body);
      print(jsonBody);
      OtpModal user = OtpModal.fromJson(jsonDecode(response.body));
      if (user.message.toString() == "OTP Verified Successfully.") {
        showLongToast(user.message ?? "");
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => SignUpScreen()),
        );
      } else {
        showLongToast(user.message ?? "");
      }
    } else
      throw Exception("Unable to get Employee list");
  }

/*
  Future<List<OtpModal>> _getEmployeeotp() async {
setState(() {
  flag1= true;
});
    var map = new Map<String, dynamic>();
    // map['shop_id']=Constant.Shop_id;
    map['otp']=currentText   ;
    map['mobile']= updatephoneControler.text;
    final response = await http.post(Constant.base_url+'api/cpsms.php',body:map);
    if (response.statusCode == 200) {

      final jsonBody = json.decode(response.body);
      print(jsonBody.toString());
      OtpModal user = OtpModal.fromJson(jsonDecode(response.body));
      if(user.message.toString()== "OTP Verified Successfully." )
      {
        setState(() {
          flag1= false;
        });
        showLongToast(user.message);
        Navigator.push(context, MaterialPageRoute(builder: (context) => Form1()));


      }
      else {
        setState(() {
          flag1= false;
        });
        showLongToast(user.message);

      }

    } else
      throw Exception("Unable to get Employee list");
  }
*/

  Widget getTitle(String title) {
    return Padding(
      padding: EdgeInsets.only(left: 20, top: 10),
      child: Text(
        title,
        style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget getTitle1(String title) {
    return Padding(
      padding: EdgeInsets.only(left: 20, top: 10),
      child: Text(
        title,
        style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.bold,
            color: FoodAppColors.black),
      ),
    );
  }

  double? _height;
  double? _width;
  double? _pixelRatio;
  bool? _large;
  bool? _medium;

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
                  colors: [FoodAppColors.boxColor1, FoodAppColors.tela],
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

  Widget circularIndi() {
    return Align(
      alignment: Alignment.center,
      child: Center(
        child: CircularProgressIndicator(),
      ),
    );
  }

  void showLongToast(String message) {
    Fluttertoast.showToast(
      msg: message,
      toastLength: Toast.LENGTH_LONG,
    );
  }
}
