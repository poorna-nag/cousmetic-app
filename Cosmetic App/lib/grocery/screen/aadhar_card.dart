import 'dart:convert';
// import 'dart:html';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:royalmart/grocery/General/AppConstant.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class AadharCardUpload extends StatefulWidget {
  AadharCardUpload({Key? key}) : super(key: key);

  @override
  State<AadharCardUpload> createState() => _AadharCardUploadState();
}

File? _image, imageshow1;
String? base64Image, imagevalue;

class _AadharCardUploadState extends State<AadharCardUpload> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                const Color.fromARGB(255, 234, 78, 133),
                const Color.fromARGB(255, 222, 70, 138),
              ],
            ),
          ),
        ),
        title: Text(
          'Upload Document',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 20,
            letterSpacing: 0.5,
          ),
        ),
        centerTitle: true,
        iconTheme: IconThemeData(color: Colors.white),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              const Color.fromARGB(255, 234, 78, 133).withOpacity(0.05),
              const Color.fromARGB(255, 201, 115, 152),
            ],
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                margin: EdgeInsets.symmetric(horizontal: 30),
                padding: EdgeInsets.all(25),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: const Color.fromARGB(255, 228, 82, 145).withOpacity(0.15),
                      blurRadius: 20,
                      offset: Offset(0, 8),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Container(
                      padding: EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            const Color.fromARGB(255, 193, 60, 118).withOpacity(0.1),
                            const Color.fromARGB(255, 221, 70, 130).withOpacity(0.05),
                          ],
                        ),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.upload_file_rounded,
                        size: 60,
                        color: const Color.fromARGB(255, 219, 57, 133),
                      ),
                    ),
                    SizedBox(height: 20),
                    Text(
                      'Upload Your Document',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: const Color.fromARGB(255, 228, 81, 150),
                        letterSpacing: 0.3,
                      ),
                    ),
                    SizedBox(height: 10),
                    Text(
                      'Choose a method to upload',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey[600],
                        letterSpacing: 0.2,
                      ),
                    ),
                    SizedBox(height: 30),
                    showIcone(context),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget showIcone(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: <Widget>[
        Container(
          child: InkWell(
            onTap: () {
              getImageC(context);
              setState(() {});
            },
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 25, vertical: 20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    const Color.fromARGB(255, 218, 65, 121),
                    const Color.fromARGB(255, 255, 64, 153),
                  ],
                ),
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: const Color.fromARGB(255, 218, 65, 121).withOpacity(0.3),
                    blurRadius: 12,
                    offset: Offset(0, 6),
                  ),
                ],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      Icons.camera_alt_rounded,
                      size: 35,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    "Camera",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0.3,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        SizedBox(width: 20),
        Container(
          child: InkWell(
            onTap: () {
              getImage(context);
              setState(() {});
            },
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 25, vertical: 20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    const Color.fromARGB(255, 218, 83, 130),
                    const Color.fromARGB(255, 234, 64, 143),
                  ],
                ),
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: const Color.fromARGB(255, 214, 54, 96).withOpacity(0.3),
                    blurRadius: 12,
                    offset: Offset(0, 6),
                  ),
                ],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      Icons.photo_library_rounded,
                      size: 35,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    "Gallery",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0.3,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  getImageC(BuildContext context) async {
    await ImagePicker().pickImage(source: ImageSource.gallery);
    String imagevalue1 = (imageshow1).toString();
    imagevalue1.length > 7
        ? imagevalue =
            imagevalue1.substring(7, (imagevalue1.lastIndexOf('') - 1)).trim()
        : imagevalue1;

    setState(() {
      base64Image = base64Encode(imageshow1!.readAsBytesSync());
      _image = new File('$imagevalue');
      print('Image Path $_image');
    });
  }

  getImage(BuildContext context) async {
    await ImagePicker().pickImage(source: ImageSource.gallery);

    String imagevalue1 = (imageshow1).toString();
    imagevalue =
        imagevalue1.substring(7, (imagevalue1.lastIndexOf('') - 1)).trim();
    setState(() {
      base64Image = base64Encode(imageshow1!.readAsBytesSync());
      print(base64Image);
      _image = new File('$imagevalue');
      print('Image Path $_image');
    });
  }

  Future _ImageUpdate() async {
    var map = new Map<String, dynamic>();
    map['aadhar'] = "data:image/png;base64," + base64Image!;
    map['user_id'] = "";
    map['kyc'] = "aadhar";

//    print(base64Image);
//    print(widget.userid);
//    print(mobileController.text);
    try {
      final response = await http.post(
          (GroceryAppConstant.base_url + 'api/kycupload.php') as Uri,
          body: map);
      if (response.statusCode == 200) {
        print(response.toString());
        // U_updateModal user = U_updateModal.fromJson(jsonDecode(response.body));
        // _showLongToast(user.message);
        // SharedPreferences pref = await SharedPreferences.getInstance();
        // pref.setString("pp", user.img);
        // setState(() {
        //   GroceryAppConstant.image = user.img;
        //   GroceryAppConstant.check = true;
        // });
        // print(user.img);
      } else
        throw Exception("Unable to get Employee list");
    } catch (Exception) {}
  }
}
