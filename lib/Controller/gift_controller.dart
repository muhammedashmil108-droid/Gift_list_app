import 'package:flutter/material.dart';
import 'package:gift_list_app/Model/gift_model.dart';
import 'package:gift_list_app/Service/gift_service.dart';

class GiftController {
  static final GiftService _giftService = GiftService();

  static ValueNotifier<List<GiftModel>> gifts =
      ValueNotifier<List<GiftModel>>(
    _giftService.getAllGifts(),
  );

  static Future<int> addGift(GiftModel gift) async {
    final id = await _giftService.addGift(gift);
    refreshGifts();
    return id;
  }

  static void refreshGifts() {
    gifts.value = _giftService.getAllGifts();
  }

  static int? getNotificationId(GiftModel gift) {
    final index = gifts.value.indexOf(gift);

    if (index == -1) return null;

    return _giftService.getGiftKey(index);
  }

  static Future<void> updateGift(
    GiftModel oldGift,
    GiftModel newGift,
  ) async {
    final index = gifts.value.indexOf(oldGift);

    if (index != -1) {
      await _giftService.updateGift(index, newGift);
      refreshGifts();
    }
  }

  static Future<void> deleteGift(GiftModel gift) async {
    final index = gifts.value.indexOf(gift);

    if (index != -1) {
      await _giftService.deleteGift(index);
      refreshGifts();
    }
  }
}