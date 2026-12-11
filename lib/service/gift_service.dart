import 'package:hive_flutter/hive_flutter.dart';
import 'package:gift_list_app/Model/gift_model.dart';

class GiftService {
  final Box<GiftModel> giftBox =
      Hive.box<GiftModel>('giftBox');

  // ADD GIFT
  Future<int> addGift(GiftModel gift) async {
    return await giftBox.add(gift);
  }

  // GET GIFTS BY USER
  List<GiftModel> getGiftsByUser(int userId) {
    return giftBox.values
        .where((gift) => gift.userId == userId)
        .toList();
  }

  // GET GIFT KEY
  int? getGiftKey(GiftModel gift) {
    for (var key in giftBox.keys) {
      if (identical(giftBox.get(key), gift)) {
        return key as int;
      }
    }
    return null;
  }

  // UPDATE GIFT
  Future<void> updateGift(
    GiftModel oldGift,
    GiftModel updatedGift,
  ) async {
    final key = getGiftKey(oldGift);

    if (key != null) {
      await giftBox.put(key, updatedGift);
    }
  }

  // DELETE GIFT
  Future<void> deleteGift(GiftModel gift) async {
    final key = getGiftKey(gift);

    if (key != null) {
      await giftBox.delete(key);
    }
  }
}