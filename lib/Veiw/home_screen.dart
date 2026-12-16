import 'package:flutter/material.dart';
import 'package:gift_list_app/Colors/app_color.dart';
import 'package:gift_list_app/Gift_card/giftcardmethods.dart';
import 'package:gift_list_app/Model/gift_model.dart';
import 'package:gift_list_app/Service/gift_service.dart';
import 'package:gift_list_app/Veiw/details_screen.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Homescreen extends StatefulWidget {
  const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}
class _HomescreenState extends State<Homescreen> {

  final GiftService _giftService = GiftService();

  String selectedCategory = 'All';
  int? currentUserId;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadCurrentUser();
  }

  // LOAD CURRENT USER ID
  Future<void> loadCurrentUser() async {
    final prefs = await SharedPreferences.getInstance();

    final userId = prefs.getInt('loggedInUserId');

    if (!mounted) return;

    setState(() {
      currentUserId = userId;
      isLoading = false;
    });
  }

  // CATEGORY BUTTON
  Widget categoryButton(String category) {
    bool isSelected = selectedCategory == category;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedCategory = category;
        });
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 15, vertical: 7),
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

  // OPEN GIFT DETAILS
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
            padding: EdgeInsets.all(12),
            child: Column(
              children: [

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    categoryButton('All'),
                    categoryButton('Pending'),
                    categoryButton('Purchased'),
                  ],
                ),

                SizedBox(height: 30),

                Expanded(
                  child: isLoading
                      ? Center(
                          child: CircularProgressIndicator(),
                        )
                      : currentUserId == null
                          ? Center(
                              child: Text('No user logged in!'),
                            )
                          : ValueListenableBuilder<Box<GiftModel>>(
                              valueListenable:
                                  _giftService.giftBox.listenable(),
                              builder: (context, box, child) {

                                return FutureBuilder<List<GiftModel>>(
                                  future: _giftService.getGiftsByUser(
                                    currentUserId!,
                                  ),
                                  builder: (context, snapshot) {

                                    if (snapshot.connectionState ==
                                        ConnectionState.waiting) {
                                      return Center(
                                        child: CircularProgressIndicator(),
                                      );
                                    }

                                    if (snapshot.hasError) {
                                      return Center(
                                        child: Text('Something went wrong!'),
                                      );
                                    }

                                    final gifts = snapshot.data ?? [];

                                    final filteredGifts = gifts.where((gift) {
                                      return selectedCategory == 'All' ||
                                          gift.status == selectedCategory;
                                    }).toList();

                                    if (filteredGifts.isEmpty) {
                                      return Center(
                                        child: Text(
                                          selectedCategory == 'All'
                                              ? 'No gifts added yet!'
                                              : 'No $selectedCategory gifts found!',
                                          style: TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.bold,
                                            color: Colors.black54,
                                          ),
                                        ),
                                      );
                                    }

                                    return ListView(
                                      padding: EdgeInsets.zero,
                                      children: filteredGifts.map((gift) {
                                        return GiftCard(
                                          image: gift.image,
                                          name: gift.name,
                                          person: 'For: ${gift.person}',
                                          price: gift.price,
                                          status: gift.status,
                                          statusColor:
                                              gift.status == 'Purchased'
                                                  ? Colors.green
                                                  : Color.fromARGB(
                                                      255, 255, 169, 9),
                                          onTap: () {
                                            openDetails(gift);
                                          },
                                        );
                                      }).toList(),
                                    );
                                  },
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
