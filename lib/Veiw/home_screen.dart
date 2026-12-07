import 'package:flutter/material.dart';
import 'package:gift_list_app/Colors/app_color.dart';
import 'package:gift_list_app/Gift_card/giftcardmethods.dart';
import 'package:gift_list_app/navigations/move_page.dart';


class Homescreen extends StatefulWidget {
  const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
 }

 class _HomescreenState extends State<Homescreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: MainColour.purple,
       title: Text(
        "GIFT LIST",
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
    
    child: Padding(
      padding:  EdgeInsets.all(12),
    
      child: Column(
        children: [
    
          // Category Filters
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
    
              // All
              Container(
                padding:  EdgeInsets.symmetric(
                  horizontal: 15,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: MainColour.purple,
                  borderRadius: BorderRadius.circular(20),
                ),
                child:  Text(
                  'All',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
    
              // Pending
              Container(
                padding:  EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(20),
                ),
                child:  Text(
                  'Pending',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
    
              // Purchased
              Container(
                padding:  EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(20),
                ),
                child:  Text(
                  'Purchased',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
    
           SizedBox(height: 60),
    
          // Gift Cards ListView
          Expanded(
           
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
              
                  GiftCard(
                    image: 'assets/images/Giftcardbox.png',
                    name: 'Watch deijdjd jedejdjeidj djieddhueh hedhedheidhediedhed ehdeihdehdehehd uidhehdedhueidh eidheihdeidheh iedjeijejd eijihdeidhe udhehiuhrui ejheidh fjrufhrfhirufh hhui3h3hi4 uirh3ih3re euhduiedhwiuehdwe uihiuhdei iehuiheuihe e3iuehi3he iuh4uih4ih',
                    person: 'For: Friend',
                    price: '₹1500',
                    status: 'Purchased',
                    statusColor: Colors.green,
                    onTap: () {
                     Movepage.goTodetailspage(context);
                    },
                  ),
              
                  GiftCard(
                    image: 'assets/images/headphone.png',
                    name: 'HeadPhones',
                    person: 'For: Brother',
                    price: '₹2000',
                    status: 'Pending',
                    statusColor: Color.fromARGB(255, 255, 169, 9),
                    onTap: () {
                     Movepage.goTodetailspage(context);
                    },
                  ),
              
                  GiftCard(
                    image: 'assets/images/book.png',
                    name:'Book',
                    person: 'For: Sister',
                    price: '₹500',
                    status: 'Pending',
                    statusColor: Color.fromARGB(255, 255, 169, 9),
                    onTap: () {
                     Movepage.goTodetailspage(context);
                    },
                  ),
              
                  GiftCard(
                    image: 'assets/images/perfume.png',
                    name: 'Perfume',
                    person: 'For: Mom',
                    price: '₹1200',
                    status: 'Purchased',
                    statusColor: Colors.green,
                    onTap: () {
                     Movepage.goTodetailspage(context);
                     },
                   ),
                 ],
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