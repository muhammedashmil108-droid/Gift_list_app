import 'package:flutter/material.dart';
import 'package:gift_list_app/Colors/app_color.dart';
import 'package:gift_list_app/Gift_card/giftcardmethods.dart';
import 'package:gift_list_app/Controller/gift_controller.dart';
import 'package:gift_list_app/Model/gift_model.dart';
import 'package:gift_list_app/Veiw/details_screen.dart';

class Homescreen extends StatefulWidget {
  const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {

  String selectedCategory = 'All';

  Widget categoryButton(String category) {
    bool isSelected = selectedCategory == category;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedCategory = category;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 15,
          vertical: 7,
        ),
        decoration: BoxDecoration(
          color: isSelected
              ? MainColour.purple
              : Colors.grey.shade300,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          category,
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  // Open Details Screen
  void openDetails(GiftModel gift) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => Giftdetailsscreen(gift: gift),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: MainColour.purple,
        title: const Text(
          "GIFT LIST",
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        shape: const RoundedRectangleBorder(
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
            padding: const EdgeInsets.all(12),

            child: Column(
              children: [

                // Category Filters
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    categoryButton('All'),
                    categoryButton('Pending'),
                    categoryButton('Purchased'),
                  ],
                ),

                const SizedBox(height: 30),

                // Gift Cards List
                Expanded(
                  child: ValueListenableBuilder<List<GiftModel>>(
                    valueListenable: GiftController.gifts,

                    builder: (context, gifts, child) {

                      final filteredGifts = gifts.where((gift) {
                        return selectedCategory == 'All' ||
                            gift.status == selectedCategory;
                      }).toList();

                      return ListView(
                        padding: EdgeInsets.zero,
                        children: [

                          // Watch
                          if (selectedCategory == 'All' ||
                              selectedCategory == 'Purchased')
                            GiftCard(
                              image: 'assets/images/Giftcardbox.png',
                              name: 'Watch',
                              person: 'For: Friend',
                              price: '₹1500',
                              status: 'Purchased',
                              statusColor: Colors.green,
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        const Giftdetailsscreen(),
                                  ),
                                );
                              },
                            ),

                          // HeadPhones
                          if (selectedCategory == 'All' ||
                              selectedCategory == 'Pending')
                            GiftCard(
                              image: 'assets/images/headphone.png',
                              name: 'HeadPhones',
                              person: 'For: Brother',
                              price: '₹2000',
                              status: 'Pending',
                              statusColor: const Color.fromARGB(
                                255, 255, 169, 9,
                              ),
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        const Giftdetailsscreen(),
                                  ),
                                );
                              },
                            ),

                          // Book
                          if (selectedCategory == 'All' ||
                              selectedCategory == 'Pending')
                            GiftCard(
                              image: 'assets/images/book.png',
                              name: 'Book',
                              person: 'For: Sister',
                              price: '₹500',
                              status: 'Pending',
                              statusColor: const Color.fromARGB(
                                255, 255, 169, 9,
                              ),
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        const Giftdetailsscreen(),
                                  ),
                                );
                              },
                            ),

                          // Perfume
                          if (selectedCategory == 'All' ||
                              selectedCategory == 'Purchased')
                            GiftCard(
                              image: 'assets/images/perfume.png',
                              name: 'Perfume',
                              person: 'For: Mom',
                              price: '₹1200',
                              status: 'Purchased',
                              statusColor: Colors.green,
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        const Giftdetailsscreen(),
                                  ),
                                );
                              },
                            ),

                          // Newly Added Gifts
                          ...filteredGifts.map((gift) {

                            return GiftCard(
                              image: gift.image,
                              name: gift.name,
                              person: 'For: ${gift.person}',
                              price: gift.price,
                              status: gift.status,

                              statusColor: gift.status == 'Purchased'
                                  ? Colors.green
                                  : const Color.fromARGB(
                                      255, 255, 169, 9,
                                    ),

                              onTap: () {
                                openDetails(gift);
                              },
                            );
                          }),
                        ],
                      );
                    },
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
