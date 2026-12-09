import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:gift_list_app/Colors/app_color.dart';
import 'package:gift_list_app/Model/gift_model.dart';
import 'package:gift_list_app/Controller/gift_controller.dart';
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

  // Store Current Gift Details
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

  // Delete Gift
  Future<void> deleteGift() async {
    if (currentGift == null) return;

    final messenger = ScaffoldMessenger.of(context);

    await GiftController.deleteGift(currentGift!);

    if (!mounted) return;

    Navigator.pop(context);

    messenger.showSnackBar(
      const SnackBar(
        content: Text('Gift deleted successfully!'),
      ),
    );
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
        title: const Text(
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
          icon: const Icon(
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
            padding: const EdgeInsets.all(18),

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

                const SizedBox(height: 28),

                // Gift Name and Status
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [

                    Expanded(
                      child: Text(
                        giftName,
                        style: const TextStyle(
                          fontSize: 23,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                    ),

                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 7,
                      ),
                      decoration: BoxDecoration(
                        color: statusColor,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        status,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                // Gift Information Card
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black,
                        blurRadius: 8,
                        offset: const Offset(0, 3),
                      )
                    ],
                  ),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      const Text(
                        'Gift Information',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),

                      const SizedBox(height: 20),

                      detailRow(
                        Icons.person_outline,
                        'Gift For',
                        person,
                      ),

                      const SizedBox(height: 18),

                      detailRow(
                        Icons.currency_rupee,
                        'Price',
                        price,
                      ),

                      const SizedBox(height: 18),

                      detailRow(
                        Icons.info_outline,
                        'Status',
                        status,
                      ),

                      if (gift?.giftDate != null) ...[
                        const SizedBox(height: 18),

                        detailRow(
                          Icons.calendar_month,
                          'Gift Date',
                          '${gift!.giftDate!.day}/${gift.giftDate!.month}/${gift.giftDate!.year}',
                        ),
                      ],

                      if (gift?.reminderTime != null) ...[
                        const SizedBox(height: 18),

                        detailRow(
                          Icons.access_time,
                          'Reminder Time',
                          gift!.reminderTime!,
                        ),
                      ],
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // Description Card
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15),
                  ),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      const Row(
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

                      const SizedBox(height: 12),

                      Text(
                        gift?.description.isNotEmpty == true
                            ? gift!.description
                            : 'No description available.',
                        style: const TextStyle(
                          fontSize: 15,
                          height: 1.5,
                          color: Colors.black87,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 28),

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
                          child: const Text(
                            'Edit',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(width: 15),

                    Expanded(
                      child: SizedBox(
                        height: 48,
                        child: ElevatedButton(
                          onPressed: () {
                            showDialog(
                              context: context,
                              builder: (dialogContext) {
                                return AlertDialog(
                                  title: const Text('Delete Gift'),
                                  content: const Text(
                                    'Are you sure you want to delete this gift?',
                                  ),
                                  actions: [

                                    TextButton(
                                      onPressed: () {
                                        Navigator.pop(dialogContext);
                                      },
                                      child: const Text('Cancel'),
                                    ),

                                    TextButton(
                                      onPressed: () async {
                                        Navigator.pop(dialogContext);

                                        await deleteGift();
                                      },
                                      child: const Text(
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
                          child: const Text(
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

                const SizedBox(height: 10),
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

        const SizedBox(width: 12),

        SizedBox(
          width: 105,
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
        ),

        Expanded(
          child: Text(
            value,
            style: const TextStyle(
              fontSize: 14,
              color: Colors.black87,
            ),
          ),
        ),
      ],
    );
  }
}
