import 'dart:convert';
import 'dart:io';
import 'package:royalmart/grocery/Auth/newMap.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;
import 'package:royalmart/grocery/General/AppConstant.dart';
import 'package:royalmart/grocery/model/RegisterModel.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'ShowAddress.dart';

class AddAddress extends StatefulWidget {
  final String valu;
  const AddAddress(this.valu) : super();
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<AddAddress> {
  InputDecoration _inputDecoration(String hint) {
    return InputDecoration(
      contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(
          color: GroceryAppColors.tela.withOpacity(0.2),
        ),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(
          color: GroceryAppColors.tela.withOpacity(0.2),
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(
          color: GroceryAppColors.tela,
          width: 2.0,
        ),
      ),
      filled: true,
      fillColor: GroceryAppColors.tela.withOpacity(0.05),
      hintText: hint,
      hintStyle: TextStyle(color: Colors.grey[400]),
    );
  }

  bool _status = false;
  final FocusNode myFocusNode = FocusNode();
  Future<File>? file;
  String status = '';
  String? user_id;

  var _formKeyad = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final stateController = TextEditingController();
  final pincodeController = TextEditingController();
  final mobileController = TextEditingController();
  final cityController = TextEditingController();
  final profilescaffoldkey = GlobalKey<ScaffoldState>();
  final address1 = TextEditingController();
  final address2 = TextEditingController();
  final labelController = TextEditingController();

  int selectedRadio = 1;

  setSelectRadio(int val) {
    setState(() {
      selectedRadio = val;
      if (3 == selectedRadio) {
        setState(() {
          _status = true;
          labelController.clear();
        });
      } else if (2 == selectedRadio) {
        setState(() {
          _status = false;
          labelController.text = "Office";
        });
      } else {
        setState(() {
          _status = false;
          labelController.text = "Home";
        });
      }
    });
  }

  SharedPreferences? pre;
  Future<void> getUserInfo() async {
    pre = await SharedPreferences.getInstance();
    String? name = pre!.getString("name");
    String? email = pre!.getString("email");
    String? mobile = pre!.getString("mobile");
    String? pin = pre!.getString("pin");
    String? city = pre!.getString("city");
    String? address = pre!.getString("address");
    String? image = pre!.getString("pp");
    user_id = pre!.getString("user_id");
    print(user_id);

    this.setState(() {
      nameController.text = name ?? "";
      emailController.text = email ?? "";
      stateController.text = 'Karnatka';
      pincodeController.text = pin ?? "";
      mobileController.text = mobile ?? "";
      cityController.text = city ?? "";
      address1.text = address ?? "";

      print("Constant.image");
      print(GroceryAppConstant.image);
      print(GroceryAppConstant.image.length);
    });
  }

  Position? position;

  void _getCurrentLocation() async {
    Position res = await Geolocator.getCurrentPosition();
    setState(() {
      position = res;
      GroceryAppConstant.latitude = position!.latitude;
      GroceryAppConstant.longitude = position!.longitude;
    });
  }

  @override
  void initState() {
    getUserInfo();
    _getCurrentLocation();
    super.initState();
    if (selectedRadio == 1) {
      setState(() {
        labelController.text = "Home";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0.0,
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [const Color.fromARGB(255, 224, 66, 108), const Color.fromARGB(255, 219, 68, 108)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        iconTheme: IconThemeData(color: Colors.white),
        title: Text(
          "Add Address",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      key: profilescaffoldkey,
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              GroceryAppColors.tela.withOpacity(0.08),
              Colors.white,
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
              child: Card(
                elevation: 8,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Form(
                    key: _formKeyad,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Address Type",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: GroceryAppColors.telamoredeep,
                          ),
                        ),
                        SizedBox(height: 8),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Radio(
                                  value: 1,
                                  groupValue: selectedRadio,
                                  onChanged: (val) => setSelectRadio(val!),
                                  activeColor: GroceryAppColors.tela,
                                  materialTapTargetSize:
                                      MaterialTapTargetSize.shrinkWrap,
                                ),
                                GestureDetector(
                                  onTap: () => setSelectRadio(1),
                                  child: Text("Home",
                                      style: TextStyle(fontSize: 13)),
                                ),
                              ],
                            ),
                            Row(
                              children: [
                                Radio(
                                  value: 2,
                                  groupValue: selectedRadio,
                                  onChanged: (val) => setSelectRadio(val!),
                                  activeColor: GroceryAppColors.tela,
                                  materialTapTargetSize:
                                      MaterialTapTargetSize.shrinkWrap,
                                ),
                                GestureDetector(
                                  onTap: () => setSelectRadio(2),
                                  child: Text("Profile",
                                      style: TextStyle(fontSize: 13)),
                                ),
                              ],
                            ),
                            Row(
                              children: [
                                Radio(
                                  value: 3,
                                  groupValue: selectedRadio,
                                  onChanged: (val) => setSelectRadio(val!),
                                  activeColor: GroceryAppColors.tela,
                                  materialTapTargetSize:
                                      MaterialTapTargetSize.shrinkWrap,
                                ),
                                GestureDetector(
                                  onTap: () => setSelectRadio(3),
                                  child: Text("Others",
                                      style: TextStyle(fontSize: 13)),
                                ),
                              ],
                            ),
                          ],
                        ),
                        if (_status) ...[
                          SizedBox(height: 8),
                          Text(
                            'Label',
                            style: TextStyle(
                              fontSize: 15.0,
                              fontWeight: FontWeight.w600,
                              color: GroceryAppColors.telamoredeep,
                            ),
                          ),
                          SizedBox(height: 8),
                          getLabel(),
                          SizedBox(height: 16),
                        ],
                        // Name Field
                        Text(
                          'Name',
                          style: TextStyle(
                            fontSize: 15.0,
                            fontWeight: FontWeight.w600,
                            color: GroceryAppColors.telamoredeep,
                          ),
                        ),
                        SizedBox(height: 8),
                        TextFormField(
                          controller: nameController,
                          validator: (String? value) {
                            if (value == null || value.isEmpty) {
                              return "Please enter the name";
                            }
                            return null;
                          },
                          decoration: _inputDecoration("Enter Your Name"),
                        ),
                        SizedBox(height: 16),
                        // Email Field
                        Text(
                          'Email Id',
                          style: TextStyle(
                            fontSize: 15.0,
                            fontWeight: FontWeight.w600,
                            color: GroceryAppColors.telamoredeep,
                          ),
                        ),
                        SizedBox(height: 8),
                        TextFormField(
                          controller: emailController,
                          validator: (String? value) {
                            if (value == null || value.isEmpty) {
                              return "Please enter the email id";
                            }
                            return null;
                          },
                          decoration: _inputDecoration("Enter Email ID"),
                        ),
                        SizedBox(height: 16),
                        // Mobile and State Row
                        Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Mobile No',
                                    style: TextStyle(
                                      fontSize: 15.0,
                                      fontWeight: FontWeight.w600,
                                      color: GroceryAppColors.telamoredeep,
                                    ),
                                  ),
                                  SizedBox(height: 8),
                                  TextFormField(
                                    controller: mobileController,
                                    keyboardType: TextInputType.number,
                                    validator: (String? value) {
                                      if (value == null || value.isEmpty) {
                                        return "Please enter mobile No";
                                      }
                                      return null;
                                    },
                                    decoration: _inputDecoration("Mobile No"),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'State',
                                    style: TextStyle(
                                      fontSize: 15.0,
                                      fontWeight: FontWeight.w600,
                                      color: GroceryAppColors.telamoredeep,
                                    ),
                                  ),
                                  SizedBox(height: 8),
                                  TextFormField(
                                    controller: stateController,
                                    validator: (String? value) {
                                      if (value == null || value.isEmpty) {
                                        return "Please enter state";
                                      }
                                      return null;
                                    },
                                    decoration: _inputDecoration("State"),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 16),
                        // City and Pincode Row
                        Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'City',
                                    style: TextStyle(
                                      fontSize: 15.0,
                                      fontWeight: FontWeight.w600,
                                      color: GroceryAppColors.telamoredeep,
                                    ),
                                  ),
                                  SizedBox(height: 8),
                                  TextFormField(
                                    controller: cityController,
                                    validator: (String? value) {
                                      if (value == null || value.isEmpty) {
                                        return "Please enter city";
                                      }
                                      return null;
                                    },
                                    decoration: _inputDecoration("City"),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Pin Code',
                                    style: TextStyle(
                                      fontSize: 15.0,
                                      fontWeight: FontWeight.w600,
                                      color: GroceryAppColors.telamoredeep,
                                    ),
                                  ),
                                  SizedBox(height: 8),
                                  TextFormField(
                                    controller: pincodeController,
                                    keyboardType: TextInputType.number,
                                    validator: (String? value) {
                                      if (value == null || value.isEmpty) {
                                        return "Please enter pincode";
                                      }
                                      return null;
                                    },
                                    decoration: _inputDecoration("Pincode"),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 16),
                        // Address Field with Map
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Address',
                              style: TextStyle(
                                fontSize: 15.0,
                                fontWeight: FontWeight.w600,
                                color: GroceryAppColors.telamoredeep,
                              ),
                            ),
                            _getEditIcon(),
                          ],
                        ),
                        SizedBox(height: 8),
                        InkWell(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => MapClass(
                                        textEditingController: address1,
                                        cityController: cityController,
                                        stateController: stateController,
                                        pincodeController: pincodeController,
                                      )),
                            );
                          },
                          child: TextFormField(
                            readOnly: true,
                            enabled: false,
                            maxLines: 5,
                            keyboardType: TextInputType.text,
                            controller: address1,
                            validator: (String? value) {
                              if (value == null || value.isEmpty) {
                                return "Please enter the address";
                              }
                              return null;
                            },
                            decoration: _inputDecoration('Address'),
                          ),
                        ),
                        _getActionButtons(),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    // Clean up the controller when the Widget is disposed
    myFocusNode.dispose();
    super.dispose();
  }

  Widget _getActionButtons() {
    return isLoadadd
        ? Center(
            child: CircularProgressIndicator(
              color: GroceryAppColors.tela,
            ),
          )
        : Padding(
            padding: const EdgeInsets.only(top: 32.0),
            child: Container(
              height: 56,
              width: MediaQuery.of(context).size.width,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    const Color.fromARGB(255, 206, 67, 121),
                    const Color.fromARGB(255, 221, 70, 105)
                  ],
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                ),
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: GroceryAppColors.tela.withOpacity(0.4),
                    spreadRadius: 0,
                    blurRadius: 12,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  shadowColor: Colors.transparent,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text(
                  "Save Address",
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0.5),
                ),
                onPressed: () {
                  setState(() {
                    if (_formKeyad.currentState!.validate()) {
                      if (pincodeController.text.length == 6) {
                        _AddAddress();
                      } else {
                        showLongToast("Enter the valide pin");
                      }
                    }
                  });
                },
              ),
            ),
          );
  }

//

/*  Future setInfo() async {
    SharedPreferences pref= await SharedPreferences.getInstance();
    pref.setString("email", emailController.text);
    pref.setString("name", nameController.text);
    pref.setString("city", cityController.text);
    pref.setString("address", address1.text);
    pref.setString("sex", _dropDownValue1);
    pref.setString("mobile", mobileController.text);
    pref.setString("pin", pincodeController.text);
    pref.setString("state", stateController.text);
    pref.setBool("isLogin", true);
//        print(user.name);
    Constant.email=emailController.text;
    Constant.name=nameController.text;

    if(Constant.isLogin){
      Navigator.push(context,
           MaterialPageRoute(builder: (context) => CheckOutPage()));


    }
    else{
      Navigator.push(context,
        MaterialPageRoute(builder: (context) => SignInPage()),);
    }

  }*/
  bool isLoadadd = false;
  Future _AddAddress() async {
    setState(() {
      isLoadadd = true;
    });
    SharedPreferences pref = await SharedPreferences.getInstance();
    String? userid = pref.getString("user_id");
    print(GroceryAppConstant.Shop_id);
    print(GroceryAppConstant.API_KEY);
    print(userid);
    print(nameController.text);
    print(mobileController.text);
    print(emailController.text);
    print(address1.text);
    print(address2.text);
    print(cityController.text);
    print(stateController.text);
    print(pincodeController.text);
    print(labelController.text);
    var map = Map<String, dynamic>();
    map['shop_id'] = GroceryAppConstant.Shop_id;
    map['X-Api-Key'] = GroceryAppConstant.API_KEY;
    map['user_id'] = user_id;
    map['full_name'] = nameController.text;
    map['mobile'] = mobileController.text;
    map['email'] = emailController.text;
    map['address1'] = address1.text;
    map['address2'] = address2.text;
    map['city'] = cityController.text;
    map['state'] = stateController.text;
    map['pincode'] = pincodeController.text;
    map['label'] = labelController.text;
    // map['lat'] = pre!.getString("lat") != null
    //     ? pre!.getString("lat")!.length > 10
    //         ? pre!.getString("lat")?.substring(0, 10)
    //         : pre!.getString("lat")
    //     : GroceryAppConstant.latitude.toStringAsFixed(10);
    // map['lng'] = pre!.getString("lng") != null
    //     ? pre!.getString("lng")!.length > 10
    //         ? pre!.getString("lng")?.substring(0, 10)
    //         : pre!.getString("lng")

    map['lat'] = GroceryAppConstant.latitude.toString().length > 10
        ? GroceryAppConstant.latitude.toString().substring(0, 9)
        : GroceryAppConstant.latitude.toStringAsFixed(7);
    map['lng'] = GroceryAppConstant.longitude.toString().length > 10
        ? GroceryAppConstant.longitude.toString().substring(0, 9)
        : GroceryAppConstant.longitude.toStringAsFixed(7);
    String link = GroceryAppConstant.base_url + "manage/api/user_address/add";
    print(link);
    print(GroceryAppConstant.longitude.toString());
    print(GroceryAppConstant.latitude.toString());

    final response = await http.post(Uri.parse(link), body: map);
    if (response.statusCode == 200) {
      print(response.body);
      OtpModal user = OtpModal.fromJson(jsonDecode(response.body));

      showLongToast(user.message.toString());
      Navigator.pop(context);
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => ShowAddress(widget.valu)),
      );
      setState(() {
        isLoadadd = false;
      });
//      RegisterModel user = RegisterModel.fromJson(jsonDecode(response.body));
    } else {
      setState(() {
        isLoadadd = false;
      });
      throw Exception("Unable to get Employee list");
    }
  }

  Widget getLabel() {
    return TextFormField(
      controller: labelController,
      validator: (String? value) {
        if (value == null || value.isEmpty) {
          return "Please enter the label";
        }
        return null;
      },
      decoration: InputDecoration(
        contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: GroceryAppColors.tela.withOpacity(0.2),
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: GroceryAppColors.tela.withOpacity(0.2),
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: GroceryAppColors.tela,
            width: 2.0,
          ),
        ),
        filled: true,
        fillColor: GroceryAppColors.tela.withOpacity(0.05),
        hintText: "Enter Label",
        hintStyle: TextStyle(color: Colors.grey[400]),
      ),
    );
  }

  Widget _getEditIcon() {
    return TextButton.icon(
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(
              builder: (context) => MapClass(
                    textEditingController: address1,
                    cityController: cityController,
                    stateController: stateController,
                    pincodeController: pincodeController,
                  )),
        );
      },
      label: Text(
        'CURRENT LOCATION',
        style: TextStyle(
          color: GroceryAppColors.tela,
          fontWeight: FontWeight.w600,
          fontSize: 12,
        ),
      ),
      icon: Icon(
        Icons.my_location_rounded,
        color: GroceryAppColors.tela,
        size: 20.0,
      ),
    );
  }
}
