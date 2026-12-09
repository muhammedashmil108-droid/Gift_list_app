import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:gift_list_app/Model/gift_model.dart';

class GiftController {
  static Box<GiftModel> get _giftBox =>
      Hive.box<GiftModel>('giftBox');

  // Get all gifts from Hive
  static ValueNotifier<List<GiftModel>> gifts =
      ValueNotifier<List<GiftModel>>(
    Hive.box<GiftModel>('giftBox').values.toList(),
  );

  // Add Gift
  static Future<void> addGift(GiftModel gift) async {
    await _giftBox.add(gift);

    gifts.value = _giftBox.values.toList();
  }

  // Refresh Gift List
  static void refreshGifts() {
    gifts.value = _giftBox.values.toList();
  }
}