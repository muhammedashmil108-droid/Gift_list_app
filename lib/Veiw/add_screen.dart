import 'package:flutter/material.dart';
import 'package:gift_list_app/Colors/app_color.dart';
import 'package:gift_list_app/navigations/move_page.dart';

class Addscreen extends StatefulWidget {
  const Addscreen({super.key});

  @override
  State<Addscreen> createState() => _AddscreenState();
}

class _AddscreenState extends State<Addscreen> {
  String? selectedStatus;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: MainColour.purple,
        leading: IconButton(
          onPressed: (){
            Movepage.goToHome1(context);
          },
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

      
        body: SafeArea(
          child: Container(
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
                      ],
                    ),
          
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
                SizedBox(height: 12,),
          
                
                        // Person NAME
          
          
                        Text(
                          "Person Name",
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
          
                          ),
                        ),
                        
                SizedBox(height: 4,),
          
                // Textformfield person name
          
                Row(
                  children: [
                    Icon(
                      Icons.person,
                      color: MainColour.purple,
                      size: 20,
                    ),
                    SizedBox(width: 8,),
          
                    Expanded(
                      
                      child: TextFormField(
                        decoration: InputDecoration(
                          hintText: "Enter person name",
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                        ),
                      ),
                      ),
                  ],
                ),
          
                SizedBox(height: 12,),
          
                
                        // Price
          
          
                        Text(
                          "Price (₹)",
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
          
                          ),
                        ),
                        
                SizedBox(height: 4,),
          
                // Textformfield price
          
                Row(
                  children: [
                    Icon(
                      Icons.currency_rupee,
                      color: MainColour.purple,
                      size: 20,
                    ),
                    SizedBox(width: 8,),
          
                    Expanded(
                      
                      child: TextFormField(
                        decoration: InputDecoration(
                          hintText: "Enter price",
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                        ),
                      ),
                      ),
                  ],
                ),
          
                SizedBox(height: 12,),
          
                // Status Label
          
          
                 Text(
                  "Status",
                   style: TextStyle(
                  fontSize: 14,
                 fontWeight: FontWeight.bold,
               ),
              ),
          
            SizedBox(height: 4),
          
              // Status Dropdown
          
          
              Row(
            children: [
            Icon(
            Icons.circle,
            color: MainColour.purple,
            size: 18,
           ),
          
               SizedBox(width: 8),
          
              Expanded(
                child: DropdownButtonFormField<String>(
          initialValue: selectedStatus,
          hint:  Text("Select status"),
          decoration: InputDecoration(
          
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
             ),
          ),
          
          items:  [
            DropdownMenuItem(
              value: "Pending",
              child: Text("Pending"),
            ),
          
            DropdownMenuItem(
              value: "Purchased",
              child: Text("Purchased"),
            ),
          ],
          
          onChanged: (value) {
            setState(() {
              selectedStatus = value;
            });
          },
                ),
              ),
            ],
          ),
          
           SizedBox(height: 12),
          
          
                // Description Label
          
          
          
          Text(
                 "Description",
          style: TextStyle(
                 fontSize: 14,
                 fontWeight: FontWeight.bold,
            ),
          ),
          
               SizedBox(height: 4),
          
                // Description TextFormField
          
          
           Row(
            crossAxisAlignment: CrossAxisAlignment.start,
              children: [
           Icon(
                Icons.description,
                color: MainColour.purple,
                size: 20,
              ),
          
               SizedBox(width: 8),
          
              Expanded(
                child: TextFormField(
          maxLines: 3,
          decoration: InputDecoration(
            hintText: "Enter description...",
           
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
                ),
              ),
            ],
          ),
          
           SizedBox(height: 15),
          
          //  Save button
          
          SizedBox(
            width: double.infinity,
            height: 45,
            child: ElevatedButton(
              onPressed: (){
                Movepage.goToHome1(context);
              },
                style: ElevatedButton.styleFrom(
                backgroundColor: MainColour.purple,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
                ),
              ),
              child:Text(
                "Save",
                style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold
                )
                ),
               ),
          ),
          
                      ],
          
                    
            ),
          ),
              
            ),
        ),
  
    );
  }
}