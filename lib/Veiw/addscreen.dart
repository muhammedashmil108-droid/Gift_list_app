import 'package:flutter/material.dart';
import 'package:gift_list_app/Colors/appcolour.dart';

class Addscreen extends StatefulWidget {
  const Addscreen({super.key});

  @override
  State<Addscreen> createState() => _AddscreenState();
}

class _AddscreenState extends State<Addscreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: MainColour.purple,
        leading: IconButton(
          onPressed: (){},
           icon:Icon(
            Icons.arrow_back,
             size: 28,
                  color:  Color.fromARGB(255, 250, 247, 247),
            ) ),
          title: Text(
        "ADD GIFT",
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
        child: SingleChildScrollView(
          padding: EdgeInsets.all(15),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [


              // Gift IMAGE
              Text(
"Gift Image",
style: TextStyle(
  fontSize: 14,
  fontWeight: FontWeight.bold
),
              ),

              SizedBox(height: 4,),

              // container
              Center(
                child: Container(
                  width: 230,
                  height: 95,
                  decoration: BoxDecoration(
                    color: Colors.white,
                       borderRadius: BorderRadius.circular(12),

                       
                  ),

                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.add_photo_alternate,
                        color: MainColour.purple,
                        size: 25,
                      ),
                      SizedBox(height: 3),

                      Text(
                        "Add Image",
                        style: TextStyle(
                          color: MainColour.purple,
                          fontSize: 13
                        ),
                      ),




                      // GIFT NAME


                      Text(
                        "Gift Name",
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,

                        ),
                      ),
                      
              SizedBox(height: 4,),

              // Textformfield Gift name

              Row(
                children: [
                  Icon(
                    Icons.card_giftcard,
                    color: MainColour.purple,
                    size: 20,
                  ),
                  SizedBox(width: 8,),

                  Expanded(
                    
                    child: TextFormField(
                      decoration: InputDecoration(
                        hintText: "Enter gift name",
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                      ),
                    ),
                    ),
                ],
              ),
                    ],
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