import 'package:flutter/material.dart';

class GiftCard extends StatelessWidget {
  final String image;
  final String name;
  final String person;
  final String price;
  final String status;
  final Color statusColor;
  final VoidCallback onTap;

  const GiftCard({
    super.key,
    required this.image,
    required this.name,
    required this.person,
    required this.price,
    required this.status,
    required this.statusColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Card(
        color: Colors.white,
        elevation: 2,
        margin: EdgeInsets.only(bottom: 22),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),

        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 8),

          child: ListTile(
            contentPadding: EdgeInsets.symmetric(horizontal: 5),
            minLeadingWidth: 58,
            horizontalTitleGap: 8,

            // Gift Image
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
            title: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                // Gift Name
                Text(
                  name,
                  softWrap: true,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),

                SizedBox(height: 5),

                // Person Name
                Text(
                  person,
                  softWrap: true,
                  style: TextStyle(
                    fontSize: 11,
                    color: Colors.black,
                  ),
                ),

                SizedBox(height: 5),

                // Price and Status
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [

                    // Price
                    Text(
                      price,
                      style: TextStyle(
                        fontSize: 10,
                        color: Colors.green,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    // Status
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 7,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: statusColor,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        status,
                        style: TextStyle(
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
    );
  }
}
