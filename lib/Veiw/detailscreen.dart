import 'package:flutter/material.dart';
import 'package:gift_list_app/Colors/appcolour.dart';
import 'package:gift_list_app/navigations/movepage.dart';

class Giftdetailsscreen extends StatefulWidget {
  const Giftdetailsscreen({super.key});

  @override
  State<Giftdetailsscreen> createState() =>
      _GiftdetailsscreenState();
}

class _GiftdetailsscreenState extends State<Giftdetailsscreen> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        backgroundColor: MainColour.purple,

        leading: IconButton(
          onPressed: () {
            Movepage.goToHome1(context);
          },
          icon:  Icon(
            Icons.arrow_back,
            color: Colors.white,
            size: 28,
          ),
        ),

        title:  Text(
          "Gift Details",
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),

        centerTitle: true,
      ),

      body: Container(
        width: double.infinity,
        height: double.infinity,

        decoration: BoxDecoration(
          gradient: AppColour.backgroundGradient,
        ),

      ),

    );
  }
}