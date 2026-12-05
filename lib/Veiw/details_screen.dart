 import 'package:flutter/material.dart';
 import 'package:gift_list_app/Colors/app_color.dart';
 import 'package:gift_list_app/navigations/move_page.dart';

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

      body: SafeArea(
        child: Container(
          width: double.infinity,
          height: double.infinity,
        
          decoration: BoxDecoration(
            gradient: AppColour.backgroundGradient,
          ),
        
          child: Column(
            children: [
        
              SizedBox(height: 20,),
        
        
              // Gift Image
        
              Container(
                width: 110,
                height: 110,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  image:  DecorationImage(
                    image: AssetImage("assets/images/Giftcardbox.png"),
                    fit: BoxFit.cover,
                  ),
                ),
        
            
              ),
              SizedBox(height: 8,),
        
              Text(
                "Watch",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
        
               SizedBox(height: 55),
        
         // Person Name Row
         Padding(
          padding:  EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            children: [
        
        Icon(
          Icons.person,
          color: MainColour.purple,
          size: 22,
        ),
        
         SizedBox(width: 15),
        
         Text(
          "For",
          style: TextStyle(
            fontSize: 15,
            color: Colors.black,
          ),
        ),
        
         Spacer(),
        
         Text(
          "Friend",
          style: TextStyle(
            fontSize: 15,
            color: Colors.black,
          ),
        ),
        
            ],
          ),
         ),
        
         SizedBox(height: 30),
        
         // Price Row
         Padding(
          padding:  EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            children: [
        
        Icon(
          Icons.currency_rupee,
          color: MainColour.purple,
          size: 22,
        ),
        
         SizedBox(width: 15),
        
         Text(
          "Price",
          style: TextStyle(
            fontSize: 15,
            color: Colors.black,
          ),
        ),
        
         Spacer(),
        
         Text(
          "₹1500",
          style: TextStyle(
            fontSize: 15,
            color: Colors.black,
          ),
        ),
        
            ],
          ),
         ),
        
        
         SizedBox(height: 30),
        
         // Status Row
         Padding(
          padding:  EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            children: [
        
        Icon(
          Icons.circle,
          color: MainColour.purple,
          size: 20,
        ),
        
         SizedBox(width: 15),
        
         Text(
          "Status",
          style: TextStyle(
            fontSize: 15,
            color: Colors.black,
          ),
        ),
        
         Spacer(),
        
        Container(
           padding:  EdgeInsets.symmetric(
            horizontal: 10,
            vertical: 5,
           ),
           decoration: BoxDecoration(
            color:  Colors.green,
            borderRadius: BorderRadius.circular(10),
           ),
        
           child:  Text(
            "Purchased",
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
           ),
           ),
           ],
           ),
           ),
        
        
           SizedBox(height: 30),
        
         // Description Section
         Padding(
          padding:  EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
        
        Row(
          children: [
        
            Icon(
              Icons.description,
              color: MainColour.purple,
              size: 22,
            ),
        
             SizedBox(width: 15),
        
             Text(
              "Description",
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
          ],
        ),
        
         SizedBox(height: 12),
        
         Text(
          "A beautiful watch purchased as a special gift for my friend.",
          style: TextStyle(
            fontSize: 14,
            color: Colors.black87,
            height: 1.5,
          ),
        ),
        
            ],
          ),
        ),
        
         SizedBox(height: 80),
        
         // edit and delete buttons
         Padding(
          padding:  EdgeInsets.symmetric(horizontal: 20),
           child: Row(
            children: [
        
        // Edit Button
         Expanded(
          child: ElevatedButton.icon(
            onPressed: () {
              Movepage.goToLoginaddpage(context);
            },
            icon:  Icon(Icons.edit),
            label:  Text("EDIT"),
            style: ElevatedButton.styleFrom(
              backgroundColor: MainColour.purple,
              foregroundColor: Colors.white,
              padding:  EdgeInsets.symmetric(vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
        ),
        
         SizedBox(width: 15),
        
        // Delete Button
        Expanded(
          child: ElevatedButton.icon(
            onPressed: () {
              showDialog(
            context: context,
            builder: (context) {
        return AlertDialog(
          title:  Text("Delete Gift?"),
        
          content:  Text(
            "Are you sure you want to delete this gift?",
           ),
        
           actions: [
        
            // Cancel Button
            TextButton(
              onPressed: () {
               Movepage.gobackdetailspage(context);
              },
              child:  Text("Cancel"),
            ),
        
            // Delete Button
            TextButton(
              onPressed: () {
              Movepage.goToHomenav(context);
              },
              child:  Text(
                "Delete",
                style: TextStyle(
                  color: Colors.red,
                ),
              ),
             ),
           ],
          );
         },
        );
            },
            icon: Icon(Icons.delete),
            label:  Text("DELETE"),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
              padding:  EdgeInsets.symmetric(vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
                   ),
                  ),
                 ),
               ),
              ],
             ),
            ),
           ],
          ),
        ),
      ),
    );
  }
}