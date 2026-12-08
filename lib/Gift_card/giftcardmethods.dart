import 'dart:convert';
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
    Widget giftImage;

    if (image.isEmpty) {
      giftImage = const Icon(
        Icons.card_giftcard,
        size: 35,
        color: Colors.purple,
      );
    } else if (image.startsWith('base64:')) {
      try {
        giftImage = Image.memory(
          base64Decode(image.substring(7)),
          height: 56,
          width: 58,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return const Icon(
              Icons.card_giftcard,
              size: 35,
              color: Colors.purple,
            );
          },
        );
      } catch (e) {
        giftImage = const Icon(
          Icons.card_giftcard,
          size: 35,
          color: Colors.purple,
        );
      }
    } else {
      giftImage = Image.asset(
        image,
        height: 56,
        width: 58,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return const Icon(
            Icons.card_giftcard,
            size: 35,
            color: Colors.purple,
          );
        },
      );
    }

    return InkWell(
      onTap: onTap,
      child: Card(
        color: Colors.white,
        elevation: 2,
        margin: const EdgeInsets.only(bottom: 22),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: ListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 5),
            minLeadingWidth: 58,
            horizontalTitleGap: 8,
            leading: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: SizedBox(
                height: 56,
                width: 58,
                child: giftImage,
              ),
            ),
            title: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  softWrap: true,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  person,
                  softWrap: true,
                  style: const TextStyle(fontSize: 13),
                ),
                const SizedBox(height: 5),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      price,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: statusColor,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        status,
                        style: TextStyle(
                          color: statusColor,
                          fontSize: 11,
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
