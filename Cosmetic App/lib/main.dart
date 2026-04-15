import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:royalmart/Auth/signin.dart';
import 'package:royalmart/General/AppConstant.dart';
import 'package:royalmart/Utils.dart';
import 'package:royalmart/grocery/General/Home.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const RoyalMartApp());
  Utils.firstTimeOpen = true;
}

class RoyalMartApp extends StatelessWidget {
  const RoyalMartApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: FoodAppConstant.appname,
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: FoodAppColors.tela,
        ),
      ),
      home: const AppEntryGate(),
    );
  }
}

class AppEntryGate extends StatefulWidget {
  const AppEntryGate({super.key});

  @override
  State<AppEntryGate> createState() => _AppEntryGateState();
}

class _AppEntryGateState extends State<AppEntryGate> {
  late final Future<bool> _isLoggedInFuture = _loadLoginState();

  Future<bool> _loadLoginState() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool('isLogin') ?? false;
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<bool>(
      future: _isLoggedInFuture,
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return Scaffold(
            backgroundColor: Colors.white,
            body: Center(
              child: CircularProgressIndicator(
                color: FoodAppColors.tela,
              ),
            ),
          );
        }

        return snapshot.data == true ? GroceryApp() : SignInPage();
      },
    );
  }
}
