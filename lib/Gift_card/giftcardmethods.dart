import 'package:flutter/material.dart';

Widget giftCard(
  String image,
  String name,
  String person,
  String price,
  String status,
  Color statusColor,{
      required VoidCallback onTap,
  }
  
) {
  return InkWell(
    onTap: onTap,
    child:
  
   Card(
    color: Colors.white,
    elevation: 2,
    margin:  EdgeInsets.only(bottom: 22),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(10),
    ),

    child: SizedBox(
      height: 68,

      child: ListTile(
        contentPadding:  EdgeInsets.symmetric(horizontal: 5),
        minLeadingWidth: 58,
        horizontalTitleGap: 8,
       

        // Leading Image
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.asset(
            image,
            height: 56,
            width: 58,
            fit: BoxFit.contain,
          ),
        ),

        // Gift Details
        title: SizedBox(
          height: 58,

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,

            children: [

              // Gift Name
              Text(
                name,
                style:  TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),

              // Person Name
              Text(
                person,
                style:  TextStyle(
                  fontSize: 11,
                  color: Colors.black,
                ),
              ),

              // Price and Status
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [

                  // Price
                  Text(
                    price,
                    style:  TextStyle(
                      fontSize: 10,
                      color: Colors.green,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  // Status
                  Container(
                    padding:  EdgeInsets.symmetric(
                      horizontal: 7,
                      vertical: 4,
                    ),

                    decoration: BoxDecoration(
                      color: statusColor,
                      borderRadius: BorderRadius.circular(10),
                    ),

                    child: Text(
                      status,
                      style:  TextStyle(
                        color: Colors.white,
                        fontSize: 9,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                ],
              ),

            ],
          ),
        ),
      ),
    ),
   ),
  );
}