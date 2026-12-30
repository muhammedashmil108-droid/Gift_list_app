import 'package:flutter/material.dart';
import 'package:gift_list_app/Colors/app_color.dart';

class GiftDetailRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;

  const GiftDetailRow({
    super.key,
    required this.icon,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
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
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: TextStyle(
              fontSize: 14,
              color: Colors.black87,
            ),
          ),
        ),
      ],
    );
  }
}