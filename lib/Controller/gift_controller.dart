import 'package:flutter/material.dart';
import 'package:gift_list_app/Model/gift_model.dart';
import 'package:gift_list_app/Service/gift_service.dart';

class GiftController {
  static final GiftService _giftService = GiftService();

  // Store currently logged-in user's ID
  static int? currentUserId;

  // Initially empty gift list
  static ValueNotifier<List<GiftModel>> gifts =
      ValueNotifier<List<GiftModel>>([]);

  // LOAD GIFTS OF LOGGED-IN USER
  static void loadUserGifts(int userId) {
    currentUserId = userId;

    gifts.value = _giftService.getGiftsByUser(userId);
  }
  
  // ADD GIFT
  static Future<int> addGift(GiftModel gift) async {
    if (currentUserId == null || gift.userId != currentUserId) {
      throw Exception('Invalid user ID');
    }

    final id = await _giftService.addGift(gift);

    refreshGifts();

    return id;
  }

  // REFRESH CURRENT USER'S GIFTS
  static void refreshGifts() {
    if (currentUserId == null) {
      gifts.value = [];
      return;
    }

    gifts.value =
        _giftService.getGiftsByUser(currentUserId!);
  }

  // GET NOTIFICATION ID
  static int? getNotificationId(GiftModel gift) {
    if (gift.userId != currentUserId) {
      return null;
    }

    return _giftService.getGiftKey(gift);
  }

  // UPDATE GIFT
  static Future<void> updateGift(
    GiftModel oldGift,
    GiftModel newGift,
  ) async {
    if (currentUserId == null ||
        oldGift.userId != currentUserId ||
        newGift.userId != currentUserId) {
      return;
    }

    await _giftService.updateGift(oldGift, newGift);

    refreshGifts();
  }

  // DELETE GIFT
  static Future<void> deleteGift(GiftModel gift) async {
    if (currentUserId == null ||
        gift.userId != currentUserId) {
      return;
    }

    await _giftService.deleteGift(gift);

    refreshGifts();
  }

  // CLEAR CURRENT SESSION
  static void clearUserGifts() {
    currentUserId = null;
    gifts.value = [];
  }
}
