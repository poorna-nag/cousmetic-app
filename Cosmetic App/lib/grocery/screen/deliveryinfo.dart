import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
import 'package:royalmart/grocery/Auth/signin.dart';
import 'package:royalmart/grocery/General/AppConstant.dart';
import 'package:royalmart/grocery/model/UserUpdateModel.dart';
import 'package:http/http.dart' as http;
import 'package:royalmart/grocery/screen/checkout.dart';

import 'package:shared_preferences/shared_preferences.dart';

class DliveryInfo extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<DliveryInfo> {
  bool _status = false;
  final FocusNode myFocusNode = FocusNode();
  Future<File>? file;
  String? status = '';
  String? base64Image, imagevalue;
  File? _image, imageshow1;
  String? errMessage = 'Error Uploading Image';
  String? user_id;
  String? url =
      "http://chuteirafc.cartacapital.com.br/wp-content/uploads/2018/12/15347041965884.jpg";

  var _formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final stateController = TextEditingController();
  final passwordController = TextEditingController();
  final pincodeController = TextEditingController();
  final mobileController = TextEditingController();
  final cityController = TextEditingController();
  final profilescaffoldkey = new GlobalKey<ScaffoldState>();
  final resignofcause = TextEditingController();
  String? _dropDownValue1;
  Future<File>? profileImg;

  @override
  void initState() {
    getUserInfo();
    super.initState();
//    getImaformation();
  }

/*  getImage(BuildContext context) async {
    imageshow1 = await ImagePicker.pickImage(source: ImageSource.gallery);
    if(imageshow1 != null) {
      File cropped = await ImageCropper.cropImage(
          sourcePath: imageshow1.path,
          aspectRatio: CropAspectRatio(
              ratioX: 1, ratioY: 1),
          compressQuality: 85,
          maxWidth: 800,
          maxHeight: 800,
          compressFormat: ImageCompressFormat.jpg,
          androidUiSettings: AndroidUiSettings(
              toolbarTitle: 'Cropper',
              toolbarColor: Colors.deepOrange,
              toolbarWidgetColor: Colors.white,
              initAspectRatio: CropAspectRatioPreset.original,
              lockAspectRatio: false

          ),

          iosUiSettings: IOSUiSettings(
            minimumAspectRatio: 1.0,
          )
      );

      this.setState((){
        imageshow1 = cropped;

      });
      Navigator.of(context).pop();
    }
    String imagevalue1 = (imageshow1).toString();
    imagevalue = imagevalue1.substring(7,(imagevalue1.lastIndexOf('')-1)).trim();

//    var image = await ImagePicker.pickImage(source: ImageSource.gallery);

    setState(() {
      base64Image = base64Encode(imageshow1.readAsBytesSync());
      _image = new File('$imagevalue');
      print('Image Path $_image');
    });
  }




  Future<void> _sowchoiceDiloge(){

    return showDialog(context: context,builder: (BuildContext context){
      return AlertDialog(
        title: Text('MAke a Choice'),
        content: SingleChildScrollView(
          child: ListBody(
            children: <Widget>[
              GestureDetector(
                child: Text('Gallery'),
                onTap: (){
                  getImage(context);
                },
              ),
              Padding(padding: EdgeInsets.all(8.0),),
              GestureDetector(
                child: Text('Camera'),
                onTap: (){
                  _OpenCamera(context);
                },
              )
            ],
          ),
        ),
      );

    });
  }*/

/*
  _OpenCamera(BuildContext context) async{
    var newImage = await ImagePicker.pickImage(source: ImageSource.camera);

    if(newImage!=null) {
      String imagevalue1 = (newImage).toString();
      imagevalue =
          imagevalue1.substring(7, (imagevalue1.lastIndexOf('') - 1)).trim();

//    var image = await ImagePicker.pickImage(source: ImageSource.gallery);

      this.setState(() {
        base64Image = base64Encode(imageshow1.readAsBytesSync());
        _image = new File('$imagevalue');
        print('Image Path $_image');
      });
    }

  }*/

  Future<void> getUserInfo() async {
    SharedPreferences pre = await SharedPreferences.getInstance();
    String? name = pre.getString("name");
    String? email = pre.getString("email");
    String? mobile = pre.getString("mobile");
    String? pin = pre.getString("pin");
    String? city = pre.getString("city");
    String? address = pre.getString("address");
    String? sex = pre.getString("sex");
    user_id = pre.getString("user_id");
    print(user_id);
    if (GroceryAppConstant.image == null) {
    } else {
      url = GroceryAppConstant.image;
    }

    this.setState(() {
      nameController.text = name ?? "";
      emailController.text = email ?? "";
      stateController.text = '';
      pincodeController.text = pin ?? "";
      mobileController.text = mobile ?? "";
      cityController.text = city ?? "";
      resignofcause.text = address ?? "";
      _dropDownValue1 = sex;
      url = GroceryAppConstant.image;
      print(url);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          elevation: 0.0,
          flexibleSpace: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [GroceryAppColors.tela, GroceryAppColors.telamoredeep],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),
          leading: IconButton(
            icon: Icon(Icons.arrow_back_ios_rounded, color: Colors.white),
            onPressed: () => Navigator.pop(context),
          ),
          title: Text(
            "Delivery Information",
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
          )),
      key: profilescaffoldkey,
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              GroceryAppColors.tela.withOpacity(0.05),
              Colors.white,
              GroceryAppColors.tela.withOpacity(0.05)
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: new ListView(
          children: <Widget>[
            Column(
              children: <Widget>[
                // Header Card
                Container(
                  margin: EdgeInsets.all(16),
                  padding: EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Colors.white.withOpacity(0.9),
                        GroceryAppColors.tela.withOpacity(0.05)
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                        color: GroceryAppColors.tela.withOpacity(0.2),
                        width: 1),
                    boxShadow: [
                      BoxShadow(
                        color: GroceryAppColors.tela.withOpacity(0.15),
                        blurRadius: 20,
                        offset: Offset(0, 10),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 60,
                        height: 60,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              GroceryAppColors.tela,
                              GroceryAppColors.telamoredeep
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: GroceryAppColors.tela.withOpacity(0.3),
                              blurRadius: 15,
                              offset: Offset(0, 5),
                            ),
                          ],
                        ),
                        child: Icon(Icons.local_shipping_outlined,
                            color: Colors.white, size: 28),
                      ),
                      SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Delivery Information',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: GroceryAppColors.telamoredeep,
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              'Please provide your delivery details',
                              style: TextStyle(
                                fontSize: 13,
                                color: GroceryAppColors.tela,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                new Container(
                  color: Colors.transparent,
                  child: Form(
                    key: _formKey,
                    child: Padding(
                      padding: EdgeInsets.only(bottom: 25.0),
                      child: new Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: <Widget>[
                          Padding(
                              padding: EdgeInsets.only(
                                  left: 25.0, right: 25.0, top: 0.0),
                              child: new Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                mainAxisSize: MainAxisSize.max,
                                children: <Widget>[],
                              )),
                          Padding(
                              padding: EdgeInsets.only(
                                  left: 25.0, right: 25.0, top: 25.0),
                              child: new Row(
                                mainAxisSize: MainAxisSize.max,
                                children: <Widget>[
                                  new Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    mainAxisSize: MainAxisSize.min,
                                    children: <Widget>[
                                      new Text(
                                        'Name',
                                        style: TextStyle(
                                            fontSize: 16.0,
                                            fontWeight: FontWeight.bold,
                                            color:
                                                GroceryAppColors.telamoredeep),
                                      ),
                                    ],
                                  ),
                                ],
                              )),
                          Padding(
                              padding: EdgeInsets.only(
                                  left: 25.0, right: 25.0, top: 2.0),
                              child: new Row(
                                mainAxisSize: MainAxisSize.max,
                                children: <Widget>[
                                  new Flexible(
                                    child: TextFormField(
                                      controller: nameController,
                                      style:
                                          TextStyle(color: Color(0xFF2E2E2E)),
                                      validator: (String? value) {
                                        if (value!.isEmpty) {
                                          return " Please enter the name";
                                        }
                                      },
                                      decoration: InputDecoration(
                                        hintText: "Enter Your Name",
                                        hintStyle: TextStyle(
                                            color: GroceryAppColors.tela
                                                .withOpacity(0.5)),
                                        filled: true,
                                        fillColor: GroceryAppColors.tela
                                            .withOpacity(0.05),
                                        prefixIcon: Container(
                                          margin: EdgeInsets.all(8),
                                          decoration: BoxDecoration(
                                            gradient: LinearGradient(
                                              colors: [
                                                GroceryAppColors.tela,
                                                GroceryAppColors.telamoredeep
                                              ],
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(8),
                                          ),
                                          child: Icon(Icons.person_outline,
                                              color: Colors.white, size: 20),
                                        ),
                                        border: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(12),
                                          borderSide: BorderSide.none,
                                        ),
                                        enabledBorder: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(12),
                                          borderSide: BorderSide(
                                              color: GroceryAppColors.tela
                                                  .withOpacity(0.2)),
                                        ),
                                        focusedBorder: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(12),
                                          borderSide: BorderSide(
                                              color: GroceryAppColors.tela,
                                              width: 2),
                                        ),
                                      ),
                                      enabled: !_status,
                                      autofocus: !_status,
                                    ),
                                  ),
                                ],
                              )),
                          Padding(
                              padding: EdgeInsets.only(
                                  left: 25.0, right: 25.0, top: 25.0),
                              child: new Row(
                                mainAxisSize: MainAxisSize.max,
                                children: <Widget>[
                                  new Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    mainAxisSize: MainAxisSize.min,
                                    children: <Widget>[
                                      new Text(
                                        'Email ID',
                                        style: TextStyle(
                                            fontSize: 16.0,
                                            fontWeight: FontWeight.bold,
                                            color:
                                                GroceryAppColors.telamoredeep),
                                      ),
                                    ],
                                  ),
                                ],
                              )),
                          Padding(
                              padding: EdgeInsets.only(
                                  left: 25.0, right: 25.0, top: 2.0),
                              child: new Row(
                                mainAxisSize: MainAxisSize.max,
                                children: <Widget>[
                                  new Flexible(
                                    child: TextFormField(
                                      controller: emailController,
                                      style:
                                          TextStyle(color: Color(0xFF2E2E2E)),
                                      validator: (String? value) {
                                        if (value!.isEmpty) {
                                          return " Please enter the email id";
                                        }
                                      },
                                      decoration: InputDecoration(
                                        hintText: "Enter Email ID",
                                        hintStyle: TextStyle(
                                            color: GroceryAppColors.tela
                                                .withOpacity(0.5)),
                                        filled: true,
                                        fillColor: GroceryAppColors.tela
                                            .withOpacity(0.05),
                                        prefixIcon: Container(
                                          margin: EdgeInsets.all(8),
                                          decoration: BoxDecoration(
                                            gradient: LinearGradient(
                                              colors: [
                                                GroceryAppColors.tela,
                                                GroceryAppColors.telamoredeep
                                              ],
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(8),
                                          ),
                                          child: Icon(Icons.email_outlined,
                                              color: Colors.white, size: 20),
                                        ),
                                        border: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(12),
                                          borderSide: BorderSide.none,
                                        ),
                                        enabledBorder: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(12),
                                          borderSide: BorderSide(
                                              color: GroceryAppColors.tela
                                                  .withOpacity(0.2)),
                                        ),
                                        focusedBorder: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(12),
                                          borderSide: BorderSide(
                                              color: GroceryAppColors.tela,
                                              width: 2),
                                        ),
                                      ),
                                      enabled: !_status,
                                    ),
                                  ),
                                ],
                              )),
                          Padding(
                              padding: EdgeInsets.only(
                                  left: 25.0, right: 25.0, top: 25.0),
                              child: new Row(
                                mainAxisSize: MainAxisSize.max,
                                children: <Widget>[
                                  new Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    mainAxisSize: MainAxisSize.min,
                                    children: <Widget>[
                                      new Text(
                                        'Mobile',
                                        style: TextStyle(
                                            fontSize: 16.0,
                                            fontWeight: FontWeight.bold,
                                            color:
                                                GroceryAppColors.telamoredeep),
                                      ),
                                    ],
                                  ),
                                ],
                              )),
                          Padding(
                              padding: EdgeInsets.only(
                                  left: 25.0, right: 25.0, top: 2.0),
                              child: new Row(
                                mainAxisSize: MainAxisSize.max,
                                children: <Widget>[
                                  new Flexible(
                                    child: new TextFormField(
                                      controller: mobileController,
                                      style:
                                          TextStyle(color: Color(0xFF2E2E2E)),
                                      keyboardType: TextInputType.number,
                                      validator: (String? value) {
                                        if (value!.isEmpty) {
                                          return " Please enter the mobile No";
                                        }
                                      },
                                      decoration: InputDecoration(
                                        hintText: "Enter Mobile Number",
                                        hintStyle: TextStyle(
                                            color: GroceryAppColors.tela
                                                .withOpacity(0.5)),
                                        filled: true,
                                        fillColor: GroceryAppColors.tela
                                            .withOpacity(0.05),
                                        prefixIcon: Container(
                                          margin: EdgeInsets.all(8),
                                          decoration: BoxDecoration(
                                            gradient: LinearGradient(
                                              colors: [
                                                GroceryAppColors.tela,
                                                GroceryAppColors.telamoredeep
                                              ],
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(8),
                                          ),
                                          child: Icon(Icons.phone_outlined,
                                              color: Colors.white, size: 20),
                                        ),
                                        border: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(12),
                                          borderSide: BorderSide.none,
                                        ),
                                        enabledBorder: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(12),
                                          borderSide: BorderSide(
                                              color: GroceryAppColors.tela
                                                  .withOpacity(0.2)),
                                        ),
                                        focusedBorder: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(12),
                                          borderSide: BorderSide(
                                              color: GroceryAppColors.tela,
                                              width: 2),
                                        ),
                                      ),
                                      enabled: false,
                                    ),
                                  ),
                                ],
                              )),
                          Padding(
                              padding: EdgeInsets.only(
                                  left: 25.0, right: 25.0, top: 25.0),
                              child: new Row(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: <Widget>[
                                  Expanded(
                                    child: Container(
                                      child: new Text(
                                        'Pin Code',
                                        style: TextStyle(
                                            fontSize: 16.0,
                                            fontWeight: FontWeight.bold,
                                            color:
                                                GroceryAppColors.telamoredeep),
                                      ),
                                    ),
                                    flex: 2,
                                  ),
                                  Expanded(
                                    child: Container(
                                      child: new Text(
                                        'State',
                                        style: TextStyle(
                                            fontSize: 16.0,
                                            fontWeight: FontWeight.bold,
                                            color:
                                                GroceryAppColors.telamoredeep),
                                      ),
                                    ),
                                    flex: 2,
                                  ),
                                ],
                              )),
                          Padding(
                              padding: EdgeInsets.only(
                                  left: 25.0, right: 25.0, top: 2.0),
                              child: new Row(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: <Widget>[
                                  Flexible(
                                    child: Padding(
                                      padding: EdgeInsets.only(right: 10.0),
                                      child: TextFormField(
                                        controller: pincodeController,
                                        style:
                                            TextStyle(color: Color(0xFF2E2E2E)),
                                        keyboardType: TextInputType.number,
                                        validator: (String? value) {
                                          if (value!.isEmpty) {
                                            return " Please enter the pincode";
                                          }
                                        },
                                        decoration: InputDecoration(
                                          hintText: "Enter Pin Code",
                                          hintStyle: TextStyle(
                                              color: GroceryAppColors.tela
                                                  .withOpacity(0.5)),
                                          filled: true,
                                          fillColor: GroceryAppColors.tela
                                              .withOpacity(0.05),
                                          prefixIcon: Icon(
                                              Icons.pin_drop_outlined,
                                              color: GroceryAppColors.tela,
                                              size: 20),
                                          border: OutlineInputBorder(
                                            borderRadius:
                                                BorderRadius.circular(12),
                                            borderSide: BorderSide.none,
                                          ),
                                          enabledBorder: OutlineInputBorder(
                                            borderRadius:
                                                BorderRadius.circular(12),
                                            borderSide: BorderSide(
                                                color: GroceryAppColors.tela
                                                    .withOpacity(0.2)),
                                          ),
                                          focusedBorder: OutlineInputBorder(
                                            borderRadius:
                                                BorderRadius.circular(12),
                                            borderSide: BorderSide(
                                                color: GroceryAppColors.tela,
                                                width: 2),
                                          ),
                                        ),
                                        enabled: !_status,
                                      ),
                                    ),
                                    flex: 2,
                                  ),
                                  Flexible(
                                    child: TextFormField(
                                      controller: stateController,
                                      style:
                                          TextStyle(color: Color(0xFF2E2E2E)),
                                      validator: (String? value) {
                                        if (value!.isEmpty) {
                                          return " Please enter the state";
                                        }
                                      },
                                      decoration: InputDecoration(
                                        hintText: "Enter State",
                                        hintStyle: TextStyle(
                                            color: GroceryAppColors.tela
                                                .withOpacity(0.5)),
                                        filled: true,
                                        fillColor: GroceryAppColors.tela
                                            .withOpacity(0.05),
                                        prefixIcon: Icon(Icons.map_outlined,
                                            color: GroceryAppColors.tela,
                                            size: 20),
                                        border: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(12),
                                          borderSide: BorderSide.none,
                                        ),
                                        enabledBorder: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(12),
                                          borderSide: BorderSide(
                                              color: GroceryAppColors.tela
                                                  .withOpacity(0.2)),
                                        ),
                                        focusedBorder: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(12),
                                          borderSide: BorderSide(
                                              color: GroceryAppColors.tela,
                                              width: 2),
                                        ),
                                      ),
                                      enabled: !_status,
                                    ),
                                    flex: 2,
                                  ),
                                ],
                              )),
                          Padding(
                              padding: EdgeInsets.only(
                                  left: 25.0, right: 25.0, top: 25.0),
                              child: new Row(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: <Widget>[
                                  Expanded(
                                    child: Container(
                                      child: new Text(
                                        'City',
                                        style: TextStyle(
                                            fontSize: 16.0,
                                            fontWeight: FontWeight.bold,
                                            color:
                                                GroceryAppColors.telamoredeep),
                                      ),
                                    ),
                                    flex: 2,
                                  ),
                                  Expanded(
                                    child: Container(
                                      child: new Text(
                                        'Gender',
                                        style: TextStyle(
                                            fontSize: 16.0,
                                            fontWeight: FontWeight.bold,
                                            color:
                                                GroceryAppColors.telamoredeep),
                                      ),
                                    ),
                                    flex: 2,
                                  ),
                                ],
                              )),
                          Container(
                            margin:
                                EdgeInsets.only(left: 20, right: 20, top: 5),
                            padding: EdgeInsets.all(0.0),
                            child: Row(children: <Widget>[
                              Expanded(
                                child: Padding(
                                  padding: EdgeInsets.all(5),
                                  child: Padding(
                                    padding: EdgeInsets.only(right: 10.0),
                                    child: TextFormField(
                                      controller: cityController,
                                      style:
                                          TextStyle(color: Color(0xFF2E2E2E)),
                                      validator: (String? value) {
                                        if (value!.isEmpty) {
                                          return " Please enter the city";
                                        }
                                      },
                                      decoration: InputDecoration(
                                        hintText: "Enter City",
                                        hintStyle: TextStyle(
                                            color: GroceryAppColors.tela
                                                .withOpacity(0.5)),
                                        filled: true,
                                        fillColor: GroceryAppColors.tela
                                            .withOpacity(0.05),
                                        prefixIcon: Icon(
                                            Icons.location_city_outlined,
                                            color: GroceryAppColors.tela,
                                            size: 20),
                                        border: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(12),
                                          borderSide: BorderSide.none,
                                        ),
                                        enabledBorder: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(12),
                                          borderSide: BorderSide(
                                              color: GroceryAppColors.tela
                                                  .withOpacity(0.2)),
                                        ),
                                        focusedBorder: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(12),
                                          borderSide: BorderSide(
                                              color: GroceryAppColors.tela,
                                              width: 2),
                                        ),
                                      ),
                                      enabled: !_status,
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(
                                width: 10,
                              ),
                              Expanded(
                                child: Container(
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 12, vertical: 4),
                                  decoration: BoxDecoration(
                                    color:
                                        GroceryAppColors.tela.withOpacity(0.05),
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(
                                        color: GroceryAppColors.tela
                                            .withOpacity(0.2)),
                                  ),
                                  child: DropdownButton(
                                    hint: _dropDownValue1 == null
                                        ? Text('Select gender',
                                            style: TextStyle(
                                                color: GroceryAppColors.tela
                                                    .withOpacity(0.5)))
                                        : Text(
                                            _dropDownValue1!,
                                            style: TextStyle(
                                                color: Color(0xFF2E2E2E)),
                                          ),
                                    isExpanded: true,
                                    icon: Icon(Icons.arrow_drop_down,
                                        color: GroceryAppColors.tela),
                                    iconSize: 30.0,
                                    underline: SizedBox(),
                                    style: TextStyle(
                                      color: Color(0xFF2E2E2E),
                                    ),
                                    items: [
                                      'Male',
                                      'Female',
                                    ].map(
                                      (val) {
                                        return DropdownMenuItem<String>(
                                          value: val,
                                          child: Text(val),
                                        );
                                      },
                                    ).toList(),
                                    onChanged: (val) {
                                      setState(
                                        () {
                                          _dropDownValue1 = val;
                                        },
                                      );
                                    },
                                  ),
                                ),
                              )
                            ]),
                          ),
                          Padding(
                            padding: EdgeInsets.only(
                                left: 25.0, right: 25.0, top: 15.0),
                            child: Container(
                                child: new TextFormField(
                                    maxLines: 4,
                                    keyboardType: TextInputType
                                        .number, // Use mobile input type for emails.
                                    controller: resignofcause,
                                    validator: (String? value) {
                                      print("Length${value!.length}");
                                      if (value.isEmpty && value.length > 10) {
                                        return " Please enter the  address";
                                      }
                                    },
                                    decoration: new InputDecoration(
                                      hintText: 'Address',
                                      labelText: 'Enter the address',
                                      focusedBorder: OutlineInputBorder(
                                        borderSide: BorderSide(
                                            color: Colors.black54, width: 3.0),
                                      ),

//                                      icon: new Icon(Icons.queue_play_next),
                                      enabledBorder: OutlineInputBorder(
                                        borderSide: BorderSide(
                                            color: Colors.black54, width: 3.0),
                                      ),
                                    ))),
                          ),
                          _getActionButtons(),
                        ],
                      ),
                    ),
                  ),
                )
              ],
            ),
          ],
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
    return Padding(
      padding: EdgeInsets.only(left: 25.0, right: 25.0, top: 45.0),
      child: new Row(
        mainAxisSize: MainAxisSize.max,
        mainAxisAlignment: MainAxisAlignment.start,
        children: <Widget>[
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(right: 10.0),
              child: Container(
                  child: Center(
                child: ElevatedButton(
                  child: new Text("Place Order"),
                  onPressed: () {
                    setState(() {
                      if (_formKey.currentState!.validate()) {
                        if (_dropDownValue1 == null) {
                          _showLongToast("Please select gender of persion");
                        } else {
                          setInfo();
//                              _getEmployee();
                        }
                      }

//                        _status = true;
                      FocusScope.of(context).requestFocus(new FocusNode());
                    });
                  },
                  style: ElevatedButton.styleFrom(
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30.0)),
                    textStyle: TextStyle(
                      color: Colors.white,
                    ),
                    padding: EdgeInsets.all(0.0),
                  ),
                ),
              )),
            ),
            flex: 2,
          ),
          /*  Expanded(
            child: Padding(
              padding: EdgeInsets.only(left: 10.0),
              child: Container(
                  child: new RaisedButton(
                    child: new Text("Cancel"),
                    textColor: Colors.white,
                    color: Colors.red,
                    onPressed: () {

                      if (Navigator.canPop(context)) {
                        Navigator.pop(context);
                      } else {
                        SystemNavigator.pop();
                      }
                      setState(() {
                      });
                    },
                    shape: new RoundedRectangleBorder(
                        borderRadius: new BorderRadius.circular(20.0)),
                  )),
            ),
            flex: 2,
          ),*/
        ],
      ),
    );
  }

  Widget _getEditIcon() {
    return new GestureDetector(
      child: new CircleAvatar(
        backgroundColor: GroceryAppColors.pink,
        radius: 14.0,
        child: new Icon(
          Icons.edit,
          color: Colors.white,
          size: 16.0,
        ),
      ),
      onTap: () {
        setState(() {
          _status = false;
        });
      },
    );
  }

//

  Future setInfo() async {
    SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString("email", emailController.text);
    pref.setString("name", nameController.text);
    pref.setString("city", cityController.text);
    pref.setString("address", resignofcause.text);
    pref.setString("sex", _dropDownValue1!);
    pref.setString("mobile", mobileController.text);
    pref.setString("pin", pincodeController.text);
    pref.setString("state", stateController.text);
    pref.setBool("isLogin", true);
//        print(user.name);
    GroceryAppConstant.email = emailController.text;
    GroceryAppConstant.name = nameController.text;

    if (GroceryAppConstant.isLogin) {
      // Navigator.push(context,
      //     new MaterialPageRoute(builder: (context) => CheckOutPage()));
    } else {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => SignInPage()),
      );
    }
  }

  void _showLongToast(String message) {
    final snackbar = new SnackBar(
      content: Text("$message"),
      backgroundColor: GroceryAppColors.tela,
    );
    ScaffoldMessenger.of(context).showSnackBar(snackbar);
  }
}
