import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:gift_list_app/Colors/app_color.dart';
import 'package:gift_list_app/Model/gift_model.dart';
import 'package:gift_list_app/Service/gift_service.dart';
import 'package:gift_list_app/Service/notification_service.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:gift_list_app/Veiw/add_screen.dart';

class Giftdetailsscreen extends StatefulWidget {
  final GiftModel? gift;

   const Giftdetailsscreen({
    super.key,
    this.gift,
  });

  @override
  State<Giftdetailsscreen> createState() =>
      _GiftdetailsscreenState();
}

class _GiftdetailsscreenState extends State<Giftdetailsscreen> {

final GiftService _giftService = GiftService();
  late GiftModel? currentGift;
  
  @override
  void initState() {
    super.initState();
    currentGift = widget.gift;
  }

  // Edit Gift
  Future<void> editGift() async {
    if (currentGift == null) return;

    final updatedGift = await Navigator.push<GiftModel>(
      context,
      MaterialPageRoute(
        builder: (context) => Addscreen(
          gift: currentGift,
        ),
      ),
    );

    if (!mounted) return;

    if (updatedGift != null) {
      setState(() {
        currentGift = updatedGift;
      });
    }
  }

//  delect
Future<void> deleteGift()async{
if(currentGift == null) return;

final messenger = ScaffoldMessenger.of(context);
try{

  // current logined user id
  final prefs = await SharedPreferences.getInstance();
  final UserId = prefs.getInt('loggedInUserId');

  if(UserId == null){
    throw Exception('Please login again');
  }
  // just look the delecting gift is surely his gift
  if(currentGift!.userId != UserId){
    throw Exception('You cannot delete another useres gift');
  }
  // get hive key before delete
  final GiftKey = await _giftService.getGiftKey(currentGift!);
  if(GiftKey == null){
    throw Exception('Gift not founded');
  }
// cencel gift noti..
await NotificationService.cancelNotification(GiftKey);
// delete gift using service
await _giftService.deleteGift(currentGift!, UserId);

if(!mounted) return;
Navigator.pop(context);
messenger.showSnackBar(
  SnackBar(
    content: Text("Gift deleted successfully"),
    ),
);
} catch (e) {
  if(!mounted) return;
  messenger.showSnackBar(
    SnackBar(
      content:  Text("Unable to delete gift: $e"),
      ),
  );
}
}

  @override
  Widget build(BuildContext context) {

    final gift = currentGift;

    final String giftName = gift?.name ?? 'Watch';
    final String person = gift?.person ?? 'Friend';
    final String price = gift?.price ?? '₹1500';
    final String status = gift?.status ?? 'Purchased';

    final Color statusColor = status == 'Purchased'
        ? Colors.green
        : Colors.orange;

    // Gift Image
    Widget giftImage;

    if (gift == null || gift.image.isEmpty) {
      giftImage = Icon(
        Icons.card_giftcard,
        size: 85,
        color: MainColour.purple,
      );
    } else if (gift.image.startsWith('base64:')) {
      try {
        giftImage = Image.memory(
          base64Decode(gift.image.substring(7)),
          fit: BoxFit.contain,
          errorBuilder: (context, error, stackTrace) {
            return Icon(
              Icons.card_giftcard,
              size: 85,
              color: MainColour.purple,
            );
          },
        );
      } catch (e) {
        giftImage = Icon(
          Icons.card_giftcard,
          size: 85,
          color: MainColour.purple,
        );
      }
    } else {
      giftImage = Image.asset(
        gift.image,
        fit: BoxFit.contain,
        errorBuilder: (context, error, stackTrace) {
          return Icon(
            Icons.card_giftcard,
            size: 85,
            color: MainColour.purple,
          );
        },
      );
    }

    return Scaffold(
      appBar: AppBar(
        title:  Text(
          'Gift Details',
          style: TextStyle(
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        backgroundColor: MainColour.purple,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon:  Icon(
            Icons.arrow_back,
            color: Colors.white,
          ),
        ),
      ),

      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: AppColour.backgroundGradient,
        ),

        child: SafeArea(
          child: SingleChildScrollView(
            padding:  EdgeInsets.all(18),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                // Gift Image
                Center(
                  child: Container(
                    height: 250,
                    width: 230,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(18),
                      child: SizedBox.expand(
                        child: giftImage,
                      ),
                    ),
                  ),
                ),

                 SizedBox(height: 28),

                // Gift Name and Status
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [

                    Expanded(
                      child: Text(
                        giftName,
                        style:  TextStyle(
                          fontSize: 23,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                    ),

                    Container(
                      padding:  EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 7,
                      ),
                      decoration: BoxDecoration(
                        color: statusColor,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        status,
                        style:  TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),

                 SizedBox(height: 20),

                // Gift Information Card
                Container(
                  width: double.infinity,
                  padding:  EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black,
                        blurRadius: 8,
                        offset:  Offset(0, 3),
                      )
                    ],
                  ),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                       Text(
                        'Gift Information',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),

                       SizedBox(height: 20),

                      detailRow(
                        Icons.person_outline,
                        'Gift For',
                        person,
                      ),

                       SizedBox(height: 18),

                      detailRow(
                        Icons.currency_rupee,
                        'Price',
                        price,
                      ),

                       SizedBox(height: 18),

                      detailRow(
                        Icons.info_outline,
                        'Status',
                        status,
                      ),

                      if (gift?.giftDate != null) ...[
                         SizedBox(height: 18),

                        detailRow(
                          Icons.calendar_month,
                          'Gift Date',
                          '${gift!.giftDate!.day}/${gift.giftDate!.month}/${gift.giftDate!.year}',
                        ),
                      ],

                      if (gift?.reminderTime != null) ...[
                         SizedBox(height: 18),

                        detailRow(
                          Icons.access_time,
                          'Reminder Time',
                          gift!.reminderTime!,
                        ),
                      ],
                    ],
                  ),
                ),

                 SizedBox(height: 20),

                // Description Card
                Container(
                  width: double.infinity,
                  padding:  EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15),
                  ),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                       Row(
                        children: [
                          Icon(
                            Icons.description_outlined,
                            color: Colors.purple,
                          ),

                          SizedBox(width: 8),

                          Text(
                            'Description',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),

                       SizedBox(height: 12),

                      Text(
                        gift?.description.isNotEmpty == true
                            ? gift!.description
                            : 'No description available.',
                        style:  TextStyle(
                          fontSize: 15,
                          height: 1.5,
                          color: Colors.black87,
                        ),
                      ),
                    ],
                  ),
                ),

                 SizedBox(height: 28),

                // Edit and Delete Buttons
                Row(
                  children: [

                    Expanded(
                      child: SizedBox(
                        height: 48,
                        child: ElevatedButton(
                          onPressed: editGift,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: MainColour.purple,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child:  Text(
                            'Edit',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),

                     SizedBox(width: 15),

                    Expanded(
                      child: SizedBox(
                        height: 48,
                        child: ElevatedButton(
                          onPressed: () {
                            showDialog(
                              context: context,
                              builder: (dialogContext) {
                                return AlertDialog(
                                  title:  Text('Delete Gift'),
                                  content:  Text(
                                    'Are you sure you want to delete this gift?',
                                  ),
                                  actions: [

                                    TextButton(
                                      onPressed: () {
                                        Navigator.pop(dialogContext);
                                      },
                                      child:  Text('Cancel'),
                                    ),

                                    TextButton(
                                      onPressed: () async {
                                        Navigator.pop(dialogContext);

                                        await deleteGift();
                                      },
                                      child:  Text(
                                        'Delete',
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
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.red,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child:  Text(
                            'Delete',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),

                 SizedBox(height: 10),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Detail Row
  Widget detailRow(
    IconData icon,
    String title,
    String value,
  ) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        Icon(
          icon,
          color: MainColour.purple,
          size: 22,
        ),

         SizedBox(width: 12),

        SizedBox(
          width: 105,
          child: Text(
            title,
            style:  TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
        ),

        Expanded(
          child: Text(
            value,
            style:  TextStyle(
              fontSize: 14,
              color: Colors.black87,
            ),
          ),
        ),
      ],
    );
  }
}
