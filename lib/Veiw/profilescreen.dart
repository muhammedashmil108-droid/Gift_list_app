import 'package:flutter/material.dart';
import 'package:gift_list_app/Colors/appcolour.dart';


class Profilescreen extends StatefulWidget {
  const Profilescreen({super.key});

  @override
  State<Profilescreen> createState() => _ProfilescreenState();
}

class _ProfilescreenState extends State<Profilescreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
         appBar: AppBar(
        backgroundColor: MainColour.purple,
        leading: IconButton(
          onPressed: (){
           Navigator.pop(context);
          },
           icon:Icon(
            Icons.arrow_back,
             size: 28,
                  color:  Color.fromARGB(255, 255, 254, 254),
            ) ),
          title: Text(
        "PROFILE",
        style: TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.bold,
          color: Colors.white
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

      
        body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient:AppColour.backgroundGradient,
        ),
    
  )
    );
  }
}