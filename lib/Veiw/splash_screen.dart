import 'package:flutter/material.dart';
import 'package:gift_list_app/Colors/app_color.dart';
import 'package:gift_list_app/navigations/move_page.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:gift_list_app/Controller/gift_controller.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:gift_list_app/Model/user_model.dart';

class Splashscreen extends StatefulWidget {
  const Splashscreen({super.key});

  @override
  State<Splashscreen> createState() => _SplashscreenState();
}

class _SplashscreenState extends State<Splashscreen> {

  @override
  void initState() {
    super.initState();

    checkLoginStatus();
  }

  // CHECK LOGIN STATUS
  Future<void> checkLoginStatus() async {

    await Future.delayed(const Duration(seconds: 4));

    final prefs = await SharedPreferences.getInstance();

    final isLoggedIn = prefs.getBool('isLoggedIn') ?? false;
    final userId = prefs.getInt('loggedInUserId');

    if (!mounted) return;

    if (isLoggedIn && userId != null) {

      // CHECK WHETHER USER EXISTS
      final userBox = Hive.box<UserModel>('userBox');

      final currentUser = userBox.get(userId);

      if (currentUser != null) {

        // LOAD GIFTS OF LOGGED-IN USER
        GiftController.loadUserGifts(userId);

        // NAVIGATE TO HOME
        Movepage.goToHomenav(context);

      } else {

        // INVALID USER SESSION
        await prefs.setBool('isLoggedIn', false);
        await prefs.remove('loggedInUser');
        await prefs.remove('loggedInUserId');

        if (!mounted) return;

        Movepage.goToLogin(context);
      }

    } else {

      // NO VALID LOGIN SESSION
      await prefs.setBool('isLoggedIn', false);
      await prefs.remove('loggedInUser');
      await prefs.remove('loggedInUserId');

      if (!mounted) return;

      Movepage.goToLogin(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: BoxDecoration(
            gradient: AppColour.backgroundGradient,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              // Giftbox Image
              Image.asset(
                'assets/images/giftbox.png',
                height: 230,
                width: 230,
                fit: BoxFit.contain,
              ),

              SizedBox(height: 22),

              // App Name
              Text(
                "Gift List App",
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: Colors.deepPurple,
                ),
              ),

              SizedBox(height: 12),

              // Tagline
              Text(
                'Save gift ideas for your\nloved ones.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.black87,
                  height: 1.6,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}