

import 'package:flutter/material.dart';
import 'package:gift_list_app/Veiw/addscreen.dart';
import 'package:gift_list_app/Veiw/detailscreen.dart';
import 'package:gift_list_app/Veiw/homescreen.dart';
import 'package:gift_list_app/Veiw/loginscreen.dart';
import 'package:gift_list_app/Veiw/signupscreen.dart';
import 'package:gift_list_app/bottomnavigation/bottomnavigationbar.dart';

class Movepage {
  static void goToLogin(BuildContext context){
    Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=> Loginscreen())
    );
  }
  static void goToHome(BuildContext context){
    Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=> Homescreen())
    );
  }
  static void goToSignup(BuildContext context){
    Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=> Signupscreen())
    );
  }
   static void goToLoginpageback(BuildContext context){
    Navigator.push(context, MaterialPageRoute(builder: (context)=> Loginscreen())
    );
}
static void goToHomenav(BuildContext context) {
  Navigator.pushReplacement(
    context, MaterialPageRoute( builder: (context) => BottomNavigation(),
    ),
  );
}
 static void goToLoginaddpage(BuildContext context){
    Navigator.push(context, MaterialPageRoute(builder: (context)=> Addscreen())
    );
}
   static void goToHome1(BuildContext context){
    Navigator.pop(context, MaterialPageRoute(builder: (context)=> BottomNavigation())
     );
   }

    static void goTodetailspage(BuildContext context){
    Navigator.push(context, MaterialPageRoute(builder: (context)=> Giftdetailsscreen())
     );
   }
   static void gobackdetailspage(BuildContext context){
    Navigator.pop(context);
   }
   static void logout(BuildContext context) {
  Navigator.pushAndRemoveUntil(
    context,
    MaterialPageRoute(
      builder: (context) =>  Loginscreen(),
    ),
    (route) => false,
  );
}
}