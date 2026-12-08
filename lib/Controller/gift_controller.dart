import 'package:flutter/material.dart';
import 'package:gift_list_app/Model/gift_model.dart';

class GiftController {
  static ValueNotifier<List<GiftModel>> gifts =
      ValueNotifier<List<GiftModel>>([]);

  static void addGift(GiftModel gift) {
    gifts.value = [...gifts.value, gift];
  }
}