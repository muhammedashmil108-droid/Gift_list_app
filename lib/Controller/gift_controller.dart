import 'package:flutter/material.dart';
import 'package:gift_list_app/Model/gift_model.dart';
import 'package:gift_list_app/service/gift_service.dart';

class GiftController {

  static final GiftService _giftService = GiftService();

  // Gift List
  static ValueNotifier<List<GiftModel>> gifts =
      ValueNotifier<List<GiftModel>>(
    _giftService.getAllGifts(),
  );

  // CREATE
  static Future<void> addGift(GiftModel gift) async {
    await _giftService.addGift(gift);
    refreshGifts();
  }

  // READ
  static void refreshGifts() {
    gifts.value = _giftService.getAllGifts();
  }

  // UPDATE
  static Future<void> updateGift(
    GiftModel oldGift,
    GiftModel newGift,
  ) async {
    int index = gifts.value.indexOf(oldGift);

    if (index != -1) {
      await _giftService.updateGift(index, newGift);
      refreshGifts();
    }
  }

  // DELETE
  static Future<void> deleteGift(GiftModel gift) async {
    int index = gifts.value.indexOf(gift);

    if (index != -1) {
      await _giftService.deleteGift(index);
      refreshGifts();
    }
  }
}