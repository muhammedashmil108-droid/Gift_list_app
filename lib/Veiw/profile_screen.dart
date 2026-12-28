import 'package:flutter/material.dart';
import 'package:gift_list_app/Colors/app_color.dart';
import 'package:gift_list_app/navigations/move_page.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:gift_list_app/Model/user_model.dart';
import 'package:gift_list_app/Model/gift_model.dart';

class Profilescreen extends StatefulWidget {
  const Profilescreen({super.key});

  @override
  State<Profilescreen> createState() => _ProfilescreenState();
}

class _ProfilescreenState extends State<Profilescreen> {

  bool isLogoutLoading = false;
  String username = "Loading...";
  String email = "Loading...";
  int? currentUserId;

  @override
  void initState() {
    super.initState();
    loadUserDetails();
  }

  // LOAD LOGGED-IN USER DETAILS
  Future<void> loadUserDetails() async {
    final prefs = await SharedPreferences.getInstance();

    final userId = prefs.getInt('loggedInUserId');

    final userBox = Hive.box<UserModel>('userBox');

    UserModel? currentUser;

    if (userId != null) {
      currentUser = userBox.get(userId);
    }

    if (!mounted) return;

    setState(() {
      currentUserId = userId;

      if (currentUser != null) {
        username = currentUser.name;
        email = currentUser.email;
      } else {
        username = "User not found";
        email = "";
      }
    });
  }

  // LOGOUT FUNCTION
  Future<void> logout() async {
    if(isLogoutLoading) return;
    setState(() {
      isLogoutLoading = true;
    });
 try {
      final prefs = await SharedPreferences.getInstance();
await prefs.setBool('isLoggedIn', false);
await prefs.remove('loggedInUser');
await prefs.remove('loggedInUserId');

if(!mounted) return;

Navigator.pop(context);
Movepage.logout(context);
  
    }catch (e){
      if(!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
     SnackBar(content: Text('Logout failed: $e'),
     backgroundColor: Colors.red,
     )
      );
    }finally {
      if(mounted){
        setState(() {
          isLogoutLoading = false;
        });
      }
    }
  
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: MainColour.purple,
        title: Text(
          "PROFILE",
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(15),
            bottomRight: Radius.circular(15),
          ),
        ),
      ),

      body: SafeArea(
        child: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: BoxDecoration(
            gradient: AppColour.backgroundGradient,
          ),
          child: Column(
            children: [

              SizedBox(height: 20),

              Icon(
                Icons.person,
                size: 85,
                color: MainColour.purple,
              ),

              SizedBox(height: 10),

              //  USERNAME
              Text(
                username,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),

              SizedBox(height: 5),

              // EMAIL
              Text(
                email,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.black,
                ),
              ),

              SizedBox(height: 25),

              // TOTAL GIFTS CARD
              ValueListenableBuilder<Box<GiftModel>>(
                valueListenable:
                    Hive.box<GiftModel>('giftBox').listenable(),
                builder: (context, box, child) {

                  final totalGifts = currentUserId == null
                      ? 0
                      : box.values
                          .where((gift) =>
                              gift.userId == currentUserId)
                          .length;

                  return Container(
                    width: 210,
                    height: 80,
                    padding: EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(
                      color: Colors.white70,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [

                        Icon(
                          Icons.card_giftcard,
                          color: MainColour.purple,
                          size: 50,
                        ),

                        SizedBox(width: 10),

                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "Total Gifts :",
                              style: TextStyle(
                                fontSize: 14,
                                fontStyle: FontStyle.italic,
                              ),
                            ),

                            Text(
                              "$totalGifts",
                              style: TextStyle(
                                fontSize: 28,
                                fontWeight: FontWeight.bold,
                              ),
                            )
                          ],
                        )
                      ],
                    ),
                  );
                },
              ),

              SizedBox(height: 50),

              // APP INFO
              Align(
                alignment: Alignment.centerLeft,
                child: TextButton.icon(
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (context) {
                        return AlertDialog(
                          title: Text("About Gift List App"),
                          content: Text(
                            "Gift List App helps you manage your gifts easily.\n"
                            "You can add, view, edit and delete your gift details.\n"
                            "Keep track of your gifts and their status in one place!",
                          ),
                          actions: [
                            TextButton(
                              onPressed: () {
                                Navigator.pop(context);
                              },
                              child: Text("OK"),
                            ),
                          ],
                        );
                      },
                    );
                  },
                  icon: Icon(
                    Icons.info_outline,
                    color: MainColour.purple,
                    size: 24,
                  ),
                  label: Text(
                    "App Info",
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              SizedBox(height: 20),

              // LOGOUT BUTTON
              Align(
                alignment: Alignment.centerLeft,
                child: TextButton.icon(
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (context) {
                        return AlertDialog(
                          title: Text("Logout"),
                          content: Text(
                            "Are you sure you want to logout?",
                          ),
                          actions: [

                            TextButton(
                              onPressed: () {
                                Navigator.pop(context);
                              },
                              child: Text("Cancel"),
                            ),

                            TextButton(
                              onPressed: isLogoutLoading ? null : logout,
                              child: isLogoutLoading
                              ? SizedBox(
                                height: 20,
                                width: 20,
                                child:  CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: Colors.red,
                                ),
                              )
                               :Text(
                                "Logout",
                                style: TextStyle(
                                  color: Colors.red,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              
                            ),

                          ],
                        );
                      },
                    );
                  },
                  icon: Icon(
                    Icons.logout,
                    color: MainColour.purple,
                    size: 24,
                  ),
                  label: Text(
                    "Logout",
                    style: TextStyle(
                      color: Colors.red,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
