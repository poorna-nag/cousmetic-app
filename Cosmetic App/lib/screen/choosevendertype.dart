import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:royalmart/General/AppConstant.dart' hide showLongToast;
import 'package:royalmart/grocery/General/AppConstant.dart';
import 'package:royalmart/General/Home.dart';
import 'package:royalmart/model/RegisterModel.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

class SelectButton extends StatefulWidget {
  @override
  _SelectCityState createState() => _SelectCityState();
}

class _SelectCityState extends State<SelectButton> {
  final pincodeController = TextEditingController();

  SharedPreferences? pref;
  void setcity() async {
    pref = await SharedPreferences.getInstance();

    // Navigator.push(context, MaterialPageRoute(builder: (context) => MyApp1()),);

    // snapshot.data[index].loc_id
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    setcity();
  }

  bool flag = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        elevation: 0.0,
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                const Color.fromARGB(255, 234, 110, 155),
                const Color.fromARGB(255, 234, 110, 155),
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
            icon: Icon(Icons.arrow_back_ios_new, color: Colors.white, size: 20),
            onPressed: () {
              if (Navigator.canPop(context)) {
                Navigator.pop(context);
              } else {
                SystemNavigator.pop();
              }
            },
          ),
        ),
        actions: <Widget>[],
        title: Text(
          "CHOOSE VENDOR TYPE",
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontFamily: 'Roboto',
            fontWeight: FontWeight.bold,
            letterSpacing: 0.5,
          ),
        ),
      ),
      body: Container(
        margin: EdgeInsets.only(top: MediaQuery.of(context).size.height / 4),
        // color:  AppColors.tela1,
        width: MediaQuery.of(context).size.width,
        // height: MediaQuery.of(context).size.height,
        child: Column(
          children: [
            // Constant.cityid==null?Container(
            //   child: Text("Yout have not selected any location ${ Constant.pinid}")
            // ): Constant.cityid.length>0?Container(
            //   child: Text("Yout selected location is ${ Constant.pinid}"),
            // ):Container(
            //   child: Text("Yout have not selected any location ${ Constant.pinid}"),
            // ),
            SizedBox(
              height: 20,
            ),

            Container(
              width: 200,
              height: 50,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    const Color.fromARGB(255, 234, 110, 155),
                    const Color.fromARGB(255, 234, 110, 155),
                  ],
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                ),
                borderRadius: BorderRadius.circular(25),
                boxShadow: [
                  BoxShadow(
                    color: GroceryAppColors.tela.withOpacity(0.3),
                    blurRadius: 12,
                    offset: Offset(0, 6),
                  ),
                ],
              ),
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: () {
                    setState(() {
                      flag = true;
                    });
                  },
                  borderRadius: BorderRadius.circular(25),
                  child: Center(
                    child: Text(
                      "One Day Delivery",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(
              height: 10,
            ),
            flag
                ? Container(
                    margin: EdgeInsets.symmetric(horizontal: 40),
                    child: TextFormField(
                      controller: pincodeController,
                      keyboardType: TextInputType.number,
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                        new LengthLimitingTextInputFormatter(6),
                      ],
                      validator: (String? value) {
                        if (value!.isEmpty) {
                          return "Please enter the pincode";
                        }
                        return null;
                      },
                      style: TextStyle(
                        fontSize: 16,
                        color: const Color.fromARGB(255, 234, 110, 155),
                      ),
                      decoration: InputDecoration(
                        hintText: "Enter Pin Code",
                        filled: true,
                        fillColor: GroceryAppColors.tela.withOpacity(0.05),
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 14,
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(
                            color: GroceryAppColors.tela.withOpacity(0.3),
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(
                            color: GroceryAppColors.tela,
                            width: 2,
                          ),
                        ),
                        errorBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(color: Colors.red),
                        ),
                        focusedErrorBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(color: Colors.red, width: 2),
                        ),
                      ),
                    ),
                  )
                : Row(),

            flag
                ? Container(
                    margin: EdgeInsets.only(top: 16, right: 40),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Container(
                          width: 120,
                          height: 45,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                const Color.fromARGB(255, 234, 110, 155),
                                const Color.fromARGB(255, 210, 29, 98),
                              ],
                            ),
                            borderRadius: BorderRadius.circular(22),
                            boxShadow: [
                              BoxShadow(
                                color: const Color.fromARGB(255, 234, 110, 155)
                                    .withOpacity(0.3),
                                blurRadius: 8,
                                offset: Offset(0, 4),
                              ),
                            ],
                          ),
                          child: Material(
                            color: Colors.transparent,
                            child: InkWell(
                              onTap: () {
                                _gefreedelivery(pincodeController.text);
                              },
                              borderRadius: BorderRadius.circular(22),
                              child: Center(
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(Icons.search,
                                        color: Colors.white, size: 20),
                                    SizedBox(width: 6),
                                    Text(
                                      "Search",
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 15,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  )
                : Row(),
            SizedBox(
              height: 30,
            ),

            Container(
              width: 200,
              height: 50,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    const Color.fromARGB(255, 234, 110, 155),
                    const Color.fromARGB(255, 210, 29, 98),
                  ],
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                ),
                borderRadius: BorderRadius.circular(25),
                boxShadow: [
                  BoxShadow(
                    color: GroceryAppColors.tela.withOpacity(0.3),
                    blurRadius: 12,
                    offset: Offset(0, 6),
                  ),
                ],
              ),
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: () {
                    setState(() {
                      flag = false;
                      pref!.setString("cityid", "");
                      FoodAppConstant.cityid = "";
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => MyApp1()),
                      );
                    });
                  },
                  borderRadius: BorderRadius.circular(25),
                  child: Center(
                    child: Text(
                      "Normal Delivery",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _gefreedelivery(String id) async {
    // print(Constant.base_url+'searchLoc.php?shop_id='+Constant.Shop_id+"&loc="+id);

    final response = await http.get((FoodAppConstant.base_url +
        'api/searchLoc.php?shop_id=' +
        FoodAppConstant.Shop_id +
        "&loc=" +
        id) as Uri);

    if (response.statusCode == 200) {
      final jsonBody = json.decode(response.body);
      print(jsonBody["loc"]);

      RegisterModel user = RegisterModel.fromJson(jsonDecode(response.body));
      if (user.success == "false") {
        showLongToast(user.message!);
      } else {
        setState(() {
          String idval = jsonBody["loc"].toString();
          // print(id);
          pref!.setString("cityid", idval);
          pref!.setString("pin", id);
          FoodAppConstant.cityid = idval;
          // print(Constant.cityid);
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => MyApp1()),
          );
        });
      }
    } else
      throw Exception("Unable to generate Employee Invoice");
//    print("123  Unable to generate Employee Invoice");
  }
}
